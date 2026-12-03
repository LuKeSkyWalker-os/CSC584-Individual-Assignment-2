
# Student Profile Management System

## CSC584 - Enterprise Programming
### Individual Assignment 2 (10%)

## Student Information

| Information | Details |
|---|---|
| Name | MUHAMMAD LUQMAN NUR HAKIM BIN KHAIRULLIZAM |
| Student ID | 2026127657 |
| Programme | Bachelor of Computer Science (Hons.) |
| Course Code | CSC584 |
| Course Name | Enterprise Programming |
| Semester | 4 |
| Assignment | Individual Assignment 2 |

## 1. Project Description

The Student Profile Management System is a Java web
application developed as an extension of Individual
Assignment 1.

The system allows users to create, store, retrieve,
search, update, delete and filter student profiles
through a user-friendly web interface.

Student information is stored permanently in an
Apache Derby database using JDBC connectivity.

The application implements the Model-View-Controller
(MVC) architecture to separate data management,
presentation and application logic.

## 2. System Features

### Core Features

- Add new student profiles.
- Store student information in a database.
- Display successfully saved profiles.
- View all registered student profiles.
- JavaBean integration.
- JDBC database connectivity.
- User-friendly interface with external CSS.

### Additional Features

- Search profiles by Student ID.
- Search profiles by full or partial name.
- Edit existing student profiles.
- Delete student profiles.
- Filter profiles by programme.
- Filter profiles by hobbies.

### Input Validation and Error Handling

- Required field validation.
- Email format validation.
- Maximum character length validation.
- Duplicate Student ID prevention.
- Read-only Student ID during editing.
- User-friendly error notifications.
- Form data retention when validation fails.
- Delete confirmation.
- Success notifications.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Java | Application logic |
| Java Servlet | Request processing |
| JSP | Dynamic web pages |
| JavaBean | Student profile data model |
| JDBC | Database connectivity |
| Apache Derby | Database management |
| HTML5 | Web page structure |
| CSS3 | User interface styling |
| NetBeans IDE 8.2 | Development environment |
| GlassFish 4.1.1 | Application server |
| Java JDK 8 | Java development environment |

## 4. System Architecture

The application follows the MVC architecture.

### Model

- ProfileBean.java
- ProfileDAO.java

The model manages student information and
database operations.

### View

- index.jsp
- profile.jsp
- viewProfiles.jsp
- editProfile.jsp
- style.css

The view provides the user interface and
displays student information.

### Controller

- ProfileServlet.java

The controller processes user requests,
performs validation and communicates with
the model and view components.

## 5. Project Structure

    CSC584-Individual-Assignment-2/
    |
    |-- src/
    |   `-- java/
    |       `-- com/csc584/
    |           |-- ProfileBean.java
    |           |-- ProfileDAO.java
    |           `-- ProfileServlet.java
    |
    |-- web/
    |   |-- index.jsp
    |   |-- profile.jsp
    |   |-- viewProfiles.jsp
    |   |-- editProfile.jsp
    |   |-- style.css
    |   `-- WEB-INF/
    |       |-- web.xml
    |       |-- glassfish-web.xml
    |       `-- glassfish-resources.xml
    |
    |-- nbproject/
    |-- screenshots/
    |-- build.xml
    |-- database.sql
    `-- README.md

## 6. Database Configuration

Database Name: StudentProfilesDB

Database Management System: Apache Derby

Database URL:

    jdbc:derby://localhost:1527/StudentProfilesDB

Database Schema: APP

Table Name: Profile

JDBC Connection Pool:

    StudentProfilesPool

JDBC Resource:

    jdbc/StudentProfilesDB

### Database Table Structure

| Column | Data Type | Constraint |
|---|---|---|
| studentID | VARCHAR(20) | Primary Key, Not Null |
| name | VARCHAR(100) | Not Null |
| programme | VARCHAR(100) | Not Null |
| email | VARCHAR(100) | Not Null |
| hobbies | VARCHAR(255) | Not Null |
| introduction | VARCHAR(500) | Not Null |

The database.sql file contains the SQL statements
required to create the Profile table and insert
sample student records.

## 7. Installation and Setup

1. Clone or download this repository.
2. Open the project using NetBeans IDE 8.2.
3. Configure Java JDK 8.
4. Configure GlassFish Server 4.1.1.
5. Start the Apache Derby database server.
6. Create a database named StudentProfilesDB.
7. Execute database.sql in the new database.
8. Configure the JDBC connection pool named
   StudentProfilesPool using the Derby database.
9. Create the JDBC resource jdbc/StudentProfilesDB
   and associate it with StudentProfilesPool.
10. Verify the database connection.
11. Clean and Build the project.
12. Run the application.

Application URL:

    http://localhost:8080/CSC584-Individual-Assignment-2/

## 8. System Screenshots

### 8.1 Add New Profile

![Add New Profile](screenshots/01-add-profile.png)

### 8.2 Successfully Saved Profile

![Saved Profile](screenshots/02-saved-profile.png)

### 8.3 View All Profiles

![View All Profiles](screenshots/03-view-profiles.png)

### 8.4 Search by Student ID

![Search by Student ID](screenshots/04-search-id.png)

### 8.5 Search by Name

![Search by Name](screenshots/05-search-name.png)

### 8.6 Edit Student Profile

![Edit Profile](screenshots/06-edit-profile.png)

### 8.7 Successfully Updated Profile

![Updated Profile](screenshots/07-update-success.png)

### 8.8 Filter by Programme

![Filter Programme](screenshots/08-filter-programme.png)

### 8.9 Filter by Hobbies

![Filter Hobbies](screenshots/09-filter-hobbies.png)

### 8.10 Successfully Deleted Profile

![Delete Profile](screenshots/10-delete-success.png)

### 8.11 Duplicate Student ID Validation

![Duplicate ID](screenshots/11-duplicate-id.png)

### 8.12 Invalid Email Validation

![Invalid Email](screenshots/12-invalid-email.png)

### 8.13 Database Records

![Database Records](screenshots/13-database-records.png)

## 9. System Testing

| No. | Test Case | Result |
|---|---|---|
| 1 | Add New Profile | PASS |
| 2 | Display Saved Profile | PASS |
| 3 | View All Profiles | PASS |
| 4 | Search by Student ID | PASS |
| 5 | Search by Name | PASS |
| 6 | Edit Profile | PASS |
| 7 | Filter by Programme | PASS |
| 8 | Filter by Hobbies | PASS |
| 9 | Delete Profile | PASS |
| 10 | Duplicate Student ID Validation | PASS |
| 11 | Invalid Email Validation | PASS |
| 12 | Clear Form | PASS |
| 13 | Navigation Links | PASS |

### Testing Summary

- Total Test Cases: 13
- Passed: 13
- Failed: 0
- Pass Rate: 100%

## 10. Conclusion

The Student Profile Management System successfully
integrates Java Servlet, JSP, JavaBean and JDBC
technologies with an Apache Derby database.

The application provides database operations,
search and filtering capabilities, input validation
and a consistent user interface.

All 13 planned functional test cases were
successfully completed.

## 11. Acknowledgement

This project was developed for educational purposes
as part of CSC584 Enterprise Programming,
Individual Assignment 2.
