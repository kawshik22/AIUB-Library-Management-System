# 📚 AIUB Library Management System

A desktop-based Library Management System developed in Python with a MySQL database and a CustomTkinter graphical interface.

This version has been **customized and extended for an academic/portfolio project by Kawshik Karmoker**. It is based on an open-source MIT-licensed project; the original license and attribution are retained in this repository.

## 🎯 Project Overview

The application provides a simple interface for managing a university library. A librarian/administrator can:

- Log in securely
- Add books
- Delete books
- View and export the book catalogue as CSV
- Issue books to students
- Record book returns
- Automatically calculate overdue fines
- View and export issued-book records
- Import books from a CSV file
- Change the fine amount
- Reset the application login password
- Optionally expose selected library information through a Telegram bot

## 🧩 Main Modules

### 1. Authentication
- MySQL-backed administrator login
- SHA-256 password hashing
- Password reset functionality

### 2. Book Management
- Add new books
- Delete books
- Track quantity and price
- Export the catalogue to CSV
- Import books from CSV

### 3. Book Issue & Return
- Record student information
- Track issue and return dates
- Automatically reduce/increase available quantity
- Calculate overdue fines after the configured loan period

### 4. Reporting
- Export book records
- Export issued-book records
- CSV-based reporting

### 5. Optional Telegram Integration
A separate Telegram bot service can provide:
- `/help`
- `/view`
- `/issued`

The Telegram bot is optional and requires the user's own bot token.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| **Python 3** | Core application programming |
| **Tkinter** | Base desktop GUI framework |
| **CustomTkinter** | Modernized desktop GUI components |
| **MySQL** | Relational database |
| **mysql-connector-python** | Python ↔ MySQL connectivity |
| **PyTelegramBotAPI** | Optional Telegram bot integration |
| **CSV** | Import/export of library data |
| **Git & GitHub** | Version control and project hosting |

## 🏗️ Architecture

```text
                  ┌───────────────────────┐
                  │   Library Administrator│
                  └───────────┬───────────┘
                              │
                              ▼
                  ┌───────────────────────┐
                  │ CustomTkinter GUI     │
                  │      main.py          │
                  └───────────┬───────────┘
                              │
                              ▼
                  ┌───────────────────────┐
                  │ MySQL Database        │
                  │    aiub_library       │
                  └───────────────────────┘
                              ▲
                              │
                  ┌───────────┴───────────┐
                  │ Optional Telegram Bot │
                  │   tele_server.py      │
                  └───────────────────────┘
```

## 📂 Project Structure

```text
AIUB-Library-Management-System/
│
├── main.py
├── tele_server.py
├── config.sql
├── csv_books.csv
├── requirements.txt
├── tele_creds.example.txt
├── .gitignore
├── LICENSE
├── ATTRIBUTION.md
└── README.md
```

## ⚙️ Installation

### 1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/AIUB-Library-Management-System.git
cd AIUB-Library-Management-System
```

### 2. Create a virtual environment (recommended)

Windows:

```bash
python -m venv .venv
.venv\Scripts\activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure MySQL

Open MySQL and run:

```sql
SOURCE config.sql;
```

This creates the `aiub_library` database and required tables.

### 5. Run the application

```bash
python main.py
```

On first run, enter your local MySQL username/password and choose the desired fine amount.

### Demo application login

```text
Username: admin
Password: admin123
```

**Change the demo password before using the application for real data.**

## 🤖 Optional Telegram Bot

If you want Telegram integration:

1. Create a Telegram bot using BotFather.
2. Copy `tele_creds.example.txt` to `tele_creds.txt`.
3. Add your MySQL username, MySQL password, and Telegram bot token.
4. Keep `tele_creds.txt` private; it is ignored by Git.
5. Run:

```bash
python tele_server.py
```

## 🗃️ Database Design

The main database tables are:

- `LIB_USERS` — administrator credentials
- `BOOKS` — library book catalogue
- `ISSUED_BOOKS` — issue/return history and fines
- `TELEBOT` — Telegram chat registrations

## 🔐 Security Notes

This is an academic/portfolio desktop application. For production deployment, additional security hardening is recommended, including:

- stronger password hashing such as Argon2/bcrypt
- parameterized SQL for every query
- stricter input validation
- encrypted secret storage
- role-based access control
- database backups
- audit logging

Never commit your real MySQL password or Telegram bot token.

## 🚀 Possible Future Improvements

- Search and filter books
- Student registration module
- Dashboard with library statistics
- Book reservation system
- Role-based librarian accounts
- Barcode/QR-code scanning
- Better password hashing
- Automated database backups
- Web/mobile version
- Email/Telegram notifications for due dates

## 👨‍💻 Author / Customization

**Kawshik Karmoker**

B.Sc. in Computer Science & Engineering  
American International University-Bangladesh (AIUB)

GitHub: https://github.com/kawshik22

## 📜 License & Attribution

This repository contains a customized derivative of an MIT-licensed Library Management System. See `LICENSE` and `ATTRIBUTION.md` for the original attribution and licensing information.

