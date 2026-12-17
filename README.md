# MovieLibrary

MovieLibrary is a full-stack web application for managing and exploring a movie catalog, with automatic movie rating enrichment through an external movie data API.

The project is developed as an individual final assignment for Telerik Academy Alpha Python and as part of my software development portfolio.

## Project Overview

The application combines a secure REST API with a user-friendly web interface. It provides role-based access control, movie management, search and sorting, and background processing for retrieving external movie ratings without blocking the main application.

## Planned Features

- User authentication with JWT.
- Role-based authorization (Admin and User).
- Movie catalog management (CRUD).
- Movie search by title.
- Movie sorting by rating.
- External movie data API integration.
- Asynchronous movie rating enrichment.
- Responsive web interface.
- Input validation and error handling.
- Unit and integration testing.
- REST API documentation with Swagger UI.

## User Roles

| Feature | User | Admin |
|---|---|---|
| Browse movies | Yes | Yes |
| Search movies | Yes | Yes |
| Sort movies | Yes | Yes |
| View movie details | Yes | Yes |
| Add movies | No | Yes |
| Update movies | No | Yes |
| Delete movies | No | Yes |

## Technology Stack

### Backend

- Python
- FastAPI
- Pydantic
- MariaDB
- Direct SQL
- JWT
- pwdlib

### Frontend

- HTML5
- CSS3
- Jinja2

### Background Processing and Integration

- FastAPI BackgroundTasks
- External Movie Data API

### Development Tools

- Git
- GitHub
- PyCharm
- Postman
- Swagger UI

## Project Architecture

The application follows a simple layered architecture with separation between database access, data models, business logic, REST API endpoints and web routes.

Both the REST API and the web interface will share the same business logic and database services.

Database operations will be implemented using direct, parameterized SQL queries without an ORM.

## Project Status

**Under Development**

- [ ] Project setup
- [ ] Database design
- [ ] Authentication and authorization
- [ ] Movie management REST API
- [ ] External API integration
- [ ] Background rating enrichment
- [ ] Web interface
- [ ] Testing
- [ ] Technical documentation
- [ ] Deployment

## Passwords:

-- Local demo accounts only. Passwords are public test credentials.
-- admin: AdminDemo123! | user: UserDemo123! | movie_fan: MovieFan123!

## Author

**Stoyan Mezinov**

Telerik Academy — Alpha Python

## Project Purpose

The main goal of this project is to demonstrate practical skills in Python backend development, REST API design, relational databases, web application security, asynchronous processing and external API integration.
