# IT Support Portfolio

I'm Santiago Castillo, a software engineering student at Western Governors University. I hold the ITIL Foundation and AWS Certified Cloud Practitioner certifications. This repository holds practice work for IT and technology support roles.

## What's here

| Item | What it shows |
| --- | --- |
| [Laptop kept disconnecting from Wi-Fi](troubleshooting/laptop-wifi-disconnects.md) | Finding the cause of a real problem on my own laptop |
| [Upgraded memory and storage in an HP laptop](troubleshooting/HP-Laptop-Upgrade.md) | Installing hardware, and a checklist for doing it safely for a user |
| [Connect to a school or work Wi-Fi network](guides/connect-to-wifi-windows-11.md) | Writing clear steps for non-technical users |
| [Set up multi-factor sign-in](guides/set-up-multi-factor-sign-in.md) | Explaining a security task simply |
| [Support info script](scripts/Get-SupportInfo.ps1) | Using PowerShell to collect the details a technician needs first |

## Using the script

The script reads basic computer details and saves them to a text file. It does not change any settings or send anything over the internet.

1. Download `Get-SupportInfo.ps1`.
2. Open PowerShell in the folder that holds the file.
3. Run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\Get-SupportInfo.ps1
   ```

4. Open `support-info.txt` in the same folder.

The report includes the computer name and network addresses, some of which may be public, so review it before sharing it.
Tested on a Lenovo laptop running Windows 11 Home.

## Note

These are personal practice projects. They were not made for, or endorsed by, any employer or school.
