# Smart Daily Goal Tracker

A mini Java Web application to manage and track daily goals using JSP, Servlets, JDBC and MySQL.

---

## Project Overview

Smart Daily Goal Tracker helps users:

- Add daily goals
- View saved goals
- Mark goals as completed
- Delete goals
- Track progress dynamically

This project demonstrates CRUD operations, database connectivity and dashboard-based progress monitoring.

---

## Tech Stack

Frontend
- HTML
- CSS
- Bootstrap 5
- JSP

Backend
- Java
- Servlets
- JDBC

Database
- MySQL

Server
- Apache Tomcat 9

IDE
- Eclipse IDE

---

## Features

### Add Goal
Users can add goals with categories such as:
- Study
- Fitness
- Personal

---

### View Goals
Displays:

- Goal ID
- Goal Title
- Category
- Status

---

### Mark Goal Completed
Updates goal status from:

Pending → Completed

---

### Delete Goal
Removes goal permanently from the database.

---

### Dynamic Dashboard
Displays:

- Total Goals
- Completed Goals
- Progress Percentage
- Dynamic Progress Bar

Progress is calculated automatically:

Progress % =  
(Completed Goals / Total Goals) × 100

---

## Project Modules

### Home Dashboard
File:
index.jsp

Contains:
- Landing page
- Goal statistics
- Progress bar
- Navigation buttons

---

### Add Goal Module
File:
addbutton.jsp

Used to:
- Enter goal title
- Select category
- Save goal

---

### Goal Processing Module
File:
addGoalServlet.java

Handles:
- Form request
- Insert into database

---

### View Goals Module
File:
viewGoals.jsp

Displays:
- All goals
- Complete button
- Delete button
- Progress dashboard

---

### Complete Goal Module
File:
CompleteGoalServlet.java

Updates goal status.

---

### Delete Goal Module
File:
DeleteGoalServlet.java

Deletes selected goal.

---

## Project Structure

```text
GoalTracker/

src/main/java/

controller/
- addGoalServlet.java
- CompleteGoalServlet.java
- DeleteGoalServlet.java

util/
- DBConnection.java


src/main/webapp/
- index.jsp
- addbutton.jsp
- viewGoals.jsp
```

---

## Database Schema

Database:
goaltracker

Table:
goals

```sql
CREATE TABLE goals(
id INT PRIMARY KEY AUTO_INCREMENT,
title VARCHAR(100),
category VARCHAR(50),
status VARCHAR(20) DEFAULT 'Pending'
);
```

---

## SQL Operations Used

Insert

```sql
INSERT INTO goals(title,category)
VALUES(?,?);
```

Select

```sql
SELECT * FROM goals;
```

Update

```sql
UPDATE goals
SET status='Completed'
WHERE id=?;
```

Delete

```sql
DELETE FROM goals
WHERE id=?;
```

---

## UI Enhancements
Implemented:
- Gradient dashboard UI
- Bootstrap cards
- Progress bar
- Hover effects
- Modern button styling
- Goal dashboard analytics

---

## Challenges Solved
During development:

- Java + Tomcat setup
- JDBC connector integration
- Servlet mapping issues
- MySQL connection debugging
- Dynamic progress calculation
- CRUD integration
- UI enhancement

---

## Learning Outcomes
This project helped in understanding:

- Java Web Development
- JSP and Servlets
- JDBC
- MySQL CRUD operations
- Tomcat deployment
- Dynamic dashboards

---

## How To Run

1 Import project in Eclipse

2 Configure Apache Tomcat

3 Create MySQL database

4 Run on server

5 Open:

http://localhost:8080/GoalTracker/

---

## Future Enhancements
Possible improvements:

- User Login
- Due Dates
- Goal Priorities
- Notifications
- Search/Filter
- Analytics Charts

---

## Screenshots
### Home Page
![Home Page](screenshots/Screenshot 2026-04-24 020303.png)
### Add Goal Form
![Add Goal](screenshots/Screenshot 2026-04-24 020826.png)
![Add Goal](screenshots/Screenshot 2026-04-24 020843.png)
### Dashboard
![Dashboard](screenshots/Screenshot 2026-04-24 020903.png.png)

---

## Author
Developed as a Java Mini Project:
Smart Daily Goal Tracker