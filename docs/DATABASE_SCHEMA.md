# Database Schema — AIUB Library Management System

Database: `aiub_library`

## Tables

### LIB_USERS
Stores administrator login credentials.

| Column | Type | Description |
|---|---|---|
| USERNAME | varchar(20) | Unique administrator username |
| PASSWORD | varchar(64) | SHA-256 password hash |

### BOOKS
Stores the library catalogue.

| Column | Type | Description |
|---|---|---|
| BOOK_ID | int | Primary key |
| BOOK_NAME | varchar(100) | Book title |
| AUTHOR_NAME | varchar(100) | Author |
| BOOK_PRICE | int | Book price |
| QTY | int | Available quantity |

### ISSUED_BOOKS
Stores book issue/return transactions.

| Column | Type | Description |
|---|---|---|
| STUDENT_ID | int | Internal transaction/student record ID |
| STUDENT_NAME | varchar(100) | Student name |
| DEPARTMENT | varchar(100) | Academic department |
| SEMESTER | varchar(30) | Current semester |
| STUDENT_NUMBER | int | Student identifier |
| BOOK_ID | int | Issued book ID |
| BOOK_PRICE | int | Price at issue time |
| ISSUE_DATE | date | Issue date |
| RETURN_DATE | date | Return date |
| FINE | int | Calculated fine |

### TELEBOT
Stores Telegram chat IDs that have registered with the optional bot.

| Column | Type | Description |
|---|---|---|
| STUDENT_ID | bigint | Telegram chat ID |

## Relationships

`ISSUED_BOOKS.BOOK_ID` logically references `BOOKS.BOOK_ID`.
The current application keeps this relationship at application level rather than enforcing a foreign-key constraint, preserving the original application's lightweight design.
