# Setup Checklist

## Windows

```cmd
cd C:\AIUB-Library-Management-System
python -m venv .venv
.venv\Scripts\activate
pip install -r requirements.txt
python main.py
```

## MySQL

1. Open MySQL Workbench or the MySQL client.
2. Run `config.sql`.
3. Confirm that `aiub_library` exists.
4. Confirm the tables `LIB_USERS`, `BOOKS`, `ISSUED_BOOKS`, and `TELEBOT` exist.
5. Start `python main.py`.

## Demo login

```text
Username: admin
Password: admin123
```

Change the password after the first successful login using the application's password reset option.

## Optional Telegram bot

Copy `tele_creds.example.txt` to `tele_creds.txt` and add your own credentials. Never commit the real credentials. Then run:

```cmd
python tele_server.py
```
