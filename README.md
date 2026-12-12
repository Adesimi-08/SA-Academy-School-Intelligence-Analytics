# SA Academy | School Intelligence & Performance Analytics

Project Overview

The SA Academy School Intelligence & Performance Analytics project explores how data analytics can support school management in monitoring academic performance, understanding attendance patterns and identifying students who may require additional academic support.

The project involved developing a relational database, connecting it to Power BI and building an interactive dashboard to transform school data into meaningful insights.

## Project Objectives

- Monitor academic performance across classes and subjects.
- Analyse student performance across different assessment types.
- Track attendance and punctuality patterns.
- Identify students who may require academic intervention.
- Support more informed, data-driven school management decisions.


## Tools and Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database creation and management |
| SQL | Database queries and data manipulation |
| draw.io | Database design and relationship visualisation |
| ODBC | Database connectivity |
| Power BI | Data modelling, analysis and dashboard development |


## Database Design

A relational database was developed using four main tables:

- Students: Student information and class assignments.
- Classes: Class details and identifiers.
- Assessments: Student scores across subjects and assessment types.
- Attendance: Daily student attendance records.

The database structure and relationships were designed and visualised using draw.io.

## Dashboard Pages

The Power BI dashboard contains four main pages:

1. School Overview: Presents key school-wide indicators and an overview of academic performance and attendance.
2. Student Performance: Examines student results, subject performance, assessment outcomes and performance categories.
3. Attendance & Engagement: Tracks attendance patterns, absence rates, punctuality and students with repeated late arrivals.
4. Student Insights & Intervention: Supports closer investigation of academic performance and highlights areas requiring management attention.

   
## Dashboard Preview

### 1. School Overview
![School Overview](./01_Overview.png)

### 2. Student Performance
![Student Performance](./02_Student%20Performance.png)

### 3. Attendance & Engagement
![Attendance & Engagement](./03_Attendance.png)

### 4. Student Insights & Intervention
![Student Insights & Intervention](./04_Insight.png)


## Key Analytical Findings

Analysis of the simulated dataset revealed:

- Three students recorded overall average scores below the 45-point performance threshold.
- Nine identified students recorded Mathematics scores below 60.
- Some students with low academic performance had zero recorded absences, suggesting that attendance alone does not explain every academic performance concern.
- Class-level and individual student analysis provided different perspectives for identifying areas requiring further investigation.

These findings highlight the importance of examining academic performance, subject-level results and attendance together when considering appropriate student support.

## Project Outcome

The project provided practical experience in relational database development, SQL, data modelling, database connectivity and Power BI dashboard development.

More importantly, it explored how data can move beyond reporting figures to support meaningful questions about teaching, learning and student outcomes.

## Dataset Note

This project uses a simulated school dataset created for learning, analysis and demonstration purposes. It does not contain actual student records or represent the operational performance of a real school.



## Project Resources

### 1. Project Documentation
[Read the Project Documentation (PDF)](./SA_Academy_System_Project.pdf)

### 2. Dashboard Walkthrough
[Download the Dashboard Walkthrough Video](./SA_Academy_System_glimpse.mp4)

### 3. SQL Database Script
[View the SQL Database Script](./Student_Performance_Attendance_Analytics_System.sql)

### 4. Database Model
[Download the MySQL Workbench Model](./Student_Performance_Attendance_Analytics_System_eer.sql.mwb)




