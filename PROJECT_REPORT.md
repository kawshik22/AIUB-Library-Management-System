# AIUB Library Management System — Project Information

## Project Type

Desktop Library Management System for a university/academic library.

## Purpose

The system digitizes common library operations such as maintaining a book catalogue, issuing books, processing returns, calculating fines, and exporting reports.

## Core Technologies

- Python 3
- CustomTkinter / Tkinter
- MySQL
- mysql-connector-python
- PyTelegramBotAPI (optional)
- CSV
- Git and GitHub

## Main Features

1. Administrator authentication
2. Add books
3. Delete books
4. View library catalogue
5. Import books from CSV
6. Export book catalogue
7. Issue books to students
8. Record returns
9. Calculate overdue fines
10. Export issued-book data
11. Password reset
12. Fine configuration
13. Optional Telegram bot integration

## Academic Customization

The original school-oriented fields were adapted to a university context:

- Class → Department
- Section → Semester
- Roll Number → Student Number
- School branding → AIUB Library / American International University-Bangladesh

## Suggested Viva/Presentation Explanation

> “I developed a Python-based desktop Library Management System backed by MySQL. The GUI is implemented with CustomTkinter, while MySQL stores administrator, book, issue, return and Telegram registration data. The system supports CRUD-style library operations, issue/return tracking, fine calculation, CSV reporting, and optional Telegram integration. I customized the application for a university library workflow with department, semester and student number fields.”

## Future Scope

- Search and filtering
- Student profiles
- Librarian roles and permissions
- Book reservation
- Barcode/QR scanning
- Dashboard and analytics
- Automated notifications
- Stronger password hashing
- Automated backups
- Web/mobile client
