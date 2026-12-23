# Module 6: Secure the Office

Basic security for the TechNova office PC using Windows PowerShell (Run as Administrator).

## Tasks and results
| Task | Result |
|---|---|
| Standard user | `opsuser` created, not in Administrators |
| Password policy | Minimum length 0 → 8, maximum age 42 → 90 days, complexity enabled |
| Firewall | Inbound `203.0.113.45` and TCP port 23 (Telnet) blocked |
| Shared folder | `C:\TechNova_Share`: opsuser Read, Administrators Full |
| Quick scan | Microsoft Defender, no new threats; real-time protection on |

## Share test
Tested on the same PC through `127.0.0.1` (no partner PC). Reading worked; creating a file was denied.

## Older detection
Defender history showed `PUADlManager:Win32/OfferCore` (17 November 2026), remediated on 18 November 2026. It did not execute and is not active.

## Files
- `secure_office.ps1`: commands used
- `screenshots/`: practical screenshots

## Conclusion
All five security tasks were completed and checked. A test from a second PC would be a further improvement.

## Screenshots

**1. Access denied without Administrator**

![Screenshot 1](screenshots/screenshot_01.png)

**2. opsuser created**

![Screenshot 2](screenshots/screenshot_02.png)

**3. Password policy before and after**

![Screenshot 3](screenshots/screenshot_03.png)

**4. Enabling password complexity**

![Screenshot 4](screenshots/screenshot_04.png)

**5. Complexity confirmed**

![Screenshot 5](screenshots/screenshot_05.png)

**6. Firewall rules**

![Screenshot 6](screenshots/screenshot_06.png)

**7. Folder created**

![Screenshot 7](screenshots/screenshot_07.png)

**8. Folder shared**

![Screenshot 8](screenshots/screenshot_08.png)

**9. Share permissions**

![Screenshot 9](screenshots/screenshot_09.png)

**10. Read test**

![Screenshot 10](screenshots/screenshot_10.png)

**11. Write denied**

![Screenshot 11](screenshots/screenshot_11.png)

**12. Connection removed**

![Screenshot 12](screenshots/screenshot_12.png)

**13. Quick scan running**

![Screenshot 13](screenshots/screenshot_13.png)

**14. Scan result**

![Screenshot 14](screenshots/screenshot_14.png)

**15. Older detection**

![Screenshot 15](screenshots/screenshot_15.png)

**16. Threat details**

![Screenshot 16](screenshots/screenshot_16.png)
