# ☁️ Cloud Resource Monitoring Database System

A **MySQL-based Cloud Resource Monitoring Database System** designed to manage cloud servers, monitor resource utilization, track alerts, and maintain downtime logs. The project demonstrates real-world database design and SQL operations for cloud infrastructure monitoring.

## 📌 Project Overview

This system helps monitor cloud infrastructure by tracking:

* Cloud servers and their status
* Cloud regions
* CPU, memory, storage, and network usage
* Server alerts and severity levels
* Server downtime and maintenance logs
* Server performance and resource utilization

## 🛠️ Technologies Used

* MySQL
* SQL
* Relational Database Design

## 🗂️ Database Structure

The project contains the following tables:

### 1. Users

Stores information about cloud system users and administrators.

### 2. Cloud Regions

Stores cloud region names and countries.

### 3. Servers

Stores server details including IP address, operating system, status, assigned user, and region.

### 4. Resource Usage

Tracks server resource utilization including:

* CPU Usage
* Memory Usage
* Storage Usage
* Network Usage

### 5. Alerts

Stores server alerts based on resource usage and system conditions.

### 6. Downtime Logs

Tracks server downtime, maintenance periods, and reasons.

## 🔗 Database Relationships

* One **User** can manage multiple servers.
* One **Cloud Region** can contain multiple servers.
* One **Server** can have multiple resource usage records.
* One **Server** can generate multiple alerts.
* One **Server** can have multiple downtime logs.

## ✨ Key Features

* Cloud server management
* Resource usage monitoring
* CPU, memory, storage, and network tracking
* Automatic high CPU usage alerts
* Server downtime tracking
* Critical alert monitoring
* Server status analysis
* Performance reporting
* Database views and stored procedures

## 📊 SQL Concepts Implemented

This project demonstrates various advanced SQL concepts:

* Database and Table Creation
* Primary Keys and Foreign Keys
* INSERT, UPDATE, and DELETE operations
* INNER JOIN and LEFT JOIN
* Aggregate Functions
* GROUP BY and ORDER BY
* Subqueries
* Views
* Stored Procedures
* Triggers
* Indexing
* Conditional Logic

## 🚨 Automated Alert System

A database trigger automatically creates an alert when CPU usage exceeds **85%**.

This demonstrates how database automation can be used for real-time infrastructure monitoring.

## 📈 Key Analysis Queries

The project includes queries to analyze:

* High CPU usage servers
* High memory usage servers
* Critical alerts
* Server status distribution
* Average CPU usage
* Server with highest storage usage
* Servers performing above average CPU usage
* Complete cloud infrastructure monitoring reports

## 👁️ Database View

A view named `server_monitoring_view` is created to provide a simplified overview of:

* Server Name
* Server Status
* CPU Usage
* Memory Usage
* Storage Usage

## ⚙️ Stored Procedure

A stored procedure named `GetServerAlerts()` retrieves server alerts along with:

* Server Name
* Alert Type
* Alert Message
* Severity

## 🚀 How to Run the Project

1. Open **MySQL Workbench**.
2. Create and select the database:

```sql
CREATE DATABASE cloud_monitoring_system;
USE cloud_monitoring_system;
```

3. Run the table creation queries.
4. Insert the sample data.
5. Execute the monitoring and analysis queries.
6. Test the trigger by inserting a high CPU usage record.

## 📁 Project Structure

```text
Cloud-Resource-Monitoring-Database-System/
│
├── database_schema.sql
├── insert_data.sql
├── sql_queries.sql
├── advanced_sql.sql
└── README.md
```

## 🎯 Skills Demonstrated

* MySQL
* SQL
* Database Design
* Relational Databases
* Cloud Resource Monitoring
* Data Analysis
* SQL Joins
* Subqueries
* Views
* Stored Procedures
* Triggers
* Indexing
* Performance Monitoring

## 👩‍💻 Author

**Kasturi Mishra**

If you found this project useful, consider giving it a ⭐ on GitHub!
