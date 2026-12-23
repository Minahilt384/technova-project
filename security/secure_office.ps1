#Requires -RunAsAdministrator
# Module 6: Secure the Office (TechNova). Run step by step in a lab PC.

# 1. Standard user (asks for a password)
net user opsuser * /add
net localgroup Administrators

# 2. Password policy
net accounts /minpwlen:8 /maxpwage:90
secedit /export /cfg C:\secpol.cfg
(Get-Content C:\secpol.cfg) -replace 'PasswordComplexity = 0','PasswordComplexity = 1' | Set-Content C:\secpol.cfg
secedit /configure /db C:\Windows\security\local.sdb /cfg C:\secpol.cfg /areas SECURITYPOLICY
Remove-Item C:\secpol.cfg
net accounts

# 3. Firewall rules
netsh advfirewall firewall add rule name="Block 203.0.113.45" dir=in action=block remoteip=203.0.113.45
netsh advfirewall firewall add rule name="Block Telnet 23" dir=in action=block protocol=TCP localport=23
netsh advfirewall firewall show rule name="Block 203.0.113.45"
netsh advfirewall firewall show rule name="Block Telnet 23"

# 4. Shared folder
mkdir C:\TechNova_Share
echo Welcome to TechNova > C:\TechNova_Share\readme.txt
net share TechNova_Share=C:\TechNova_Share /GRANT:opsuser,READ /GRANT:Administrators,FULL
net share TechNova_Share

# 4b. Test as opsuser (writing should be denied)
net use \\127.0.0.1\TechNova_Share /user:$env:COMPUTERNAME\opsuser *
dir \\127.0.0.1\TechNova_Share
type \\127.0.0.1\TechNova_Share\readme.txt
echo test > \\127.0.0.1\TechNova_Share\new.txt
net use \\127.0.0.1\TechNova_Share /delete

# 5. Quick scan
Start-MpScan -ScanType QuickScan
Get-MpComputerStatus | Select-Object QuickScanStartTime, QuickScanEndTime, AntivirusEnabled, RealTimeProtectionEnabled
