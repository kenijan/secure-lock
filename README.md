Secure Lock 🔐

A terminal-based lock screen that automatically starts when you open the terminal.
Supports Termux, Kali Linux, Ubuntu, Debian, Arch, and Alpine (Acode).

---

Features

- Terminal lock screen
- Auto start on terminal launch
- Hidden password input
- ".env" configuration
- Auto install dependencies
- OS detection
- Optional fastfetch banner

---

Folder Structure

project/

├── setup.sh

├── main.py

└── README.md

After setup:

~/.secure-lock/

 ├── main.py
 
 └── .env

---

Requirements

- Python 3
- pip
- bash shell

---

Installation

Clone or download files:
```bash
setup.sh
main.py
```
Make setup executable:
```bash
chmod +x setup.sh
```
Run setup:
```bash
./setup.sh
```
---

Setup Wizard

You will be prompted:
```txt
Enter Name
Enter Username
Enter Password
Confirm Password
```
---

Auto Start

After installation, the lock screen will automatically start when opening terminal.

This line will be added to:

~/.bashrc
```bash
python ~/.secure-lock/main.py
```
---

Disable Auto Start

Edit bashrc:
```bash
nano ~/.bashrc
```
Save and restart terminal.

---

Manual Run
```bash
python ~/.secure-lock/main.py
```
---

Update Password

Edit ".env" file:
```bash
nano ~/.secure-lock/.env
```
---

Uninstall
```bash
rm -rf ~/.secure-lock
```
Remove from ".bashrc" manually.

---

Supported OS

- Termux
- Kali Linux
- Ubuntu
- Debian
- Arch Linux
- Alpine (Acode)

---

Troubleshooting

main.py not found

Make sure "main.py" exists before running setup:

ls

---

fastfetch not installed

Install manually:

Termux:
```bash
pkg install fastfetch
```
Kali / Ubuntu:
```bash
sudo apt install fastfetch
```
Alpine:
```bash
apk add fastfetch
```
---

Author

Kenijan

---

License

Free to use and modify.