# Online-Course-Platform
# Online Course Platform Database

![Project cover](cover.png)

A relational database for an online learning website, where instructors publish courses and students enroll in them. I built it with **MySQL Workbench** as a database course project.

## The idea

The platform owner needs to keep courses, users and enrollments organized, and to know which courses are popular.

## Tables

| Table | What it stores |
|---|---|
| `categories` | Course categories (a category may have no courses yet) |
| `users` | Students and instructors, each with a unique email and a role |
| `courses` | Title and price; each course has one category and one instructor |
| `enrollments` | Enrollment date and completion percentage |

## ER diagram

```mermaid
erDiagram
    CATEGORIES ||--o{ COURSES : has
    USERS ||--o{ COURSES : creates
    USERS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : receives

    CATEGORIES {
        int category_id PK
        string name
    }
    USERS {
        int user_id PK
        string name
        string email UK
        string role
    }
    COURSES {
        int course_id PK
        string title
        decimal price
        int category_id FK
        int instructor_id FK
    }
    ENROLLMENTS {
        int student_id PK, FK
        int course_id PK, FK
        date enrollment_date
        int completion_percentage
    }
```

## Relationships

- One category has many courses (1:M).
- One instructor creates many courses (1:M).
- Students and courses have a many-to-many relationship (M:N), resolved through the `enrollments` table.

## Business rules

| Rule | How it is handled |
|---|---|
| Every user has a unique email | `UNIQUE` constraint |
| Completion percentage is between 0 and 100 | `CHECK` constraint |
| A student enrolls in a course only once | Composite primary key |
| Only instructors can create courses | Documented rule (a simple constraint cannot check it) |

## Reports

- The most popular courses
- The courses of each instructor
- The courses a student is enrolled in

The number of students in a course is not stored. It is calculated from the enrollments.

## Project files

| File | Contents |
|---|---|
| `create_tables.sql` | Creates the database and tables |
| `insert_data.sql` | Sample data |
| `queries.sql` | Report queries |

## How to run

1. Open MySQL Workbench and connect to your server.
2. Run `create_tables.sql`, then `insert_data.sql`.
3. Run `queries.sql` to see the reports.

## What I learned

- Turning a client's description into an ERD, then into tables
- Resolving a many-to-many relationship with a junction table
- Using constraints, and documenting the rules they cannot enforce
