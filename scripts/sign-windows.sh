#!/bin/sh
# SPDX-FileCopyrightText: 2026 Corey Koval <ckoval7@gmail.com>
# SPDX-License-Identifier: GPL-3.0-or-later

# Signs Windows files in place with Azure Artifact Signing, through jsign. The build
# workflow runs it, and makensis runs it for the installer and uninstaller when
# scripts/build-installer.sh sees SIGNING_TOKEN. Local builds stay unsigned.
#
#   scripts/sign-windows.sh file.exe...
#
# It needs JSIGN_JAR (the jsign jar), SIGNING_ENDPOINT (such as
# eus.codesigning.azure.net), SIGNING_ACCOUNT, SIGNING_PROFILE, and SIGNING_TOKEN,
# an access token for https://codesigning.azure.net. jsign reads the token from
# the environment, so it never appears on a command line.
set -eu

missing=
for name in JSIGN_JAR SIGNING_ENDPOINT SIGNING_ACCOUNT SIGNING_PROFILE SIGNING_TOKEN; do
	eval "value=\${$name:-}"
	if [ -z "$value" ]; then
		missing="$missing $name"
	fi
done
if [ -n "$missing" ]; then
	echo "sign-windows.sh: not set:$missing" >&2
	exit 1
fi
if [ $# -eq 0 ]; then
	echo "usage: scripts/sign-windows.sh file.exe..." >&2
	exit 1
fi

# Artifact Signing certificates last three days, so the timestamp is what keeps a
# signature valid. One run for all the files keeps the signing quota down.
exec java -jar "$JSIGN_JAR" \
	--storetype TRUSTEDSIGNING \
	--keystore "$SIGNING_ENDPOINT" \
	--storepass env:SIGNING_TOKEN \
	--alias "$SIGNING_ACCOUNT/$SIGNING_PROFILE" \
	--tsaurl http://timestamp.acs.microsoft.com \
	--tsmode RFC3161 \
	"$@"
