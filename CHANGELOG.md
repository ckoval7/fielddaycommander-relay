## Unreleased

## 26.12.2 - 2026-12-19

- When you restart Field Day Commander Relay, the status page shows the last saved event name under **Event**. The name updates automatically.
- The GitHub release notes link to VirusTotal scans of the Windows installer and the portable version so you can check the results before you run either file.
- The status window now closes when you choose **Quit relay** from the tray menu.
- On wide screens, the **Start at sign-in** card now lines up with the other setup cards on the status page.
- Cards on the status page now stand out more against the background in both light and dark themes.

## 26.12.1 - 2026-12-15

- Once your operating period ends, you'll see its end time in UTC on the Field Day Commander Relay status page.
- The Windows installer and the portable version are now digitally signed.
- The relay now includes the security fixes from Go 1.27.5.

## 26.11.1 - 2026-11-07

- Connect Field Day Commander Relay to Field Day Commander with an enrollment code to send contacts from N3FJP, N1MM Logger+, WSJT-X, JTDX, ADIF log files, and loggers that send ADIF over UDP.
- Sync contacts, edits, and deletes in both directions with N3FJP over TCP networking. Join your club's existing N3FJP network server, or let N3FJP PCs connect to the relay.
- When N3FJP PCs connect to the relay, you can keep logging without internet access. Keep the relay running while you log, since those PCs don't keep their own log.
- Receive contacts, edits, and deletes from N1MM Logger+, or collect contacts from ADIF files and UDP broadcasts. These connections send contacts to Field Day Commander only.
- Keep collected contacts on disk during a server outage and send them when the connection returns. Choose a station for contacts without a station name, or use your choice for all contacts.
- Install on 64-bit Windows 10 or later without administrator rights, with an option to start at sign-in, or run the portable version without installing. A status page shows connections and queued contacts.
