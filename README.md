# Remote Backup Script

PowerShell script to perform remote backup of the `C:` drive on multiple machines using `wbadmin`.

---

## 🔧 What the Script Does

- Connects to each machine listed in the script.
- Executes `wbadmin` to create a full backup of the `C:` drive.
- Prompts for credentials with administrative privileges on the target machines.

---

## 🚀 How to Run

1. Open **PowerShell as Administrator**.
2. Run the script using the following command:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .emote_backup_script.ps1
   ```

3. Enter the credentials when prompted.

---

## 🛡️ Add Devices to TrustedHosts

Before running the script, make sure to add all target IPs to the **TrustedHosts** list to allow remote connections.

Run the following command from your machine (as Administrator):

```powershell
Set-Item WSMan:\localhost\Client\TrustedHosts -Value "IP1,IP2,IP3" -Force
```

> Replace `IP1,IP2,IP3` with the actual IP addresses of the target machines.

---

## 📦 Requirements

- PowerShell 5.1 or later
- Administrative privileges
- Remote machines must allow PowerShell remoting

---

## 📁 Notes

- Ensure that `WinRM` is enabled on all target machines.
- The script uses `wbadmin` which is available on Windows Server and some editions of Windows.
