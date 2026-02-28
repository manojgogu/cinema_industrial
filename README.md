# 🎬 CineVerse — Cinema & Film Industry Portal

A full-stack web application for browsing movies, reading/writing reviews, finding theater showtimes, and booking tickets.

## Tech Stack

| Layer      | Technology                            |
|------------|---------------------------------------|
| **Frontend** | HTML5, CSS3, Bootstrap 5.3, JSP, JavaScript |
| **Backend**  | Java Servlets, JSP, JDBC              |
| **Database** | MySQL 8.0                             |
| **Auth**     | Session-based with SHA-256 hashing    |
| **Architecture** | MVC (Model-View-Controller)      |

## Project Structure

```
cinema_film/
├── sql/schema.sql           # Database schema + seed data
├── src/com/cinemafilm/
│   ├── model/               # POJOs (User, Movie, Genre, Review, Theater, Showtime, Booking)
│   ├── dao/                 # Data Access Objects (JDBC CRUD)
│   ├── controller/          # Servlets (Auth, Movie, Review, Theater, Booking, Admin)
│   └── filter/              # AuthFilter for protected routes
├── web/
│   ├── WEB-INF/web.xml      # Deployment descriptor
│   ├── css/style.css        # Custom cinematic dark theme
│   ├── js/main.js           # Client-side interactions
│   ├── includes/            # Shared header.jsp & footer.jsp
│   ├── admin/               # Admin dashboard & management pages
│   ├── error/               # Custom 404 & 500 pages
│   └── *.jsp                # Public pages (index, movies, reviews, theaters, booking, profile)
└── README.md
```

## Setup Instructions

### 1. Database Setup
```sql
-- Run in MySQL
source d:/cinema_film/sql/schema.sql;
```

### 2. Configure Database Connection
Edit `src/com/cinemafilm/dao/DBUtil.java` with your MySQL credentials:
```java
private static final String URL  = "jdbc:mysql://localhost:3306/cinema_film_db";
private static final String USER = "root";
private static final String PASSWORD = "your_password";
```

### 3. Deploy to Tomcat
1. Place `mysql-connector-java-8.x.jar` in `web/WEB-INF/lib/`
2. Place `jstl-1.2.jar` in `web/WEB-INF/lib/`
3. Compile Java sources and deploy to Tomcat's `webapps/` directory
4. Access at `http://localhost:8080/cinema_film/`

### 4. Default Credentials

| Role  | Email                  | Password  |
|-------|------------------------|-----------|
| Admin | admin@cinemafilm.com   | admin123  |
| User  | john@example.com       | user123   |

## Features

- **🎬 Movie Catalog** — Browse, search, filter by genre
- **⭐ Reviews** — Read & write reviews with star ratings
- **🏢 Theaters** — View theaters and their showtimes
- **🎫 Bookings** — Book tickets with seat selection and pricing
- **👤 User Auth** — Register, login, profile with SHA-256
- **🛡️ Admin Panel** — Dashboard with stats, manage movies/users/theaters/showtimes
- **📱 Responsive** — Mobile-first Bootstrap 5 design
- **🌙 Dark Theme** — Premium cinematic dark mode
