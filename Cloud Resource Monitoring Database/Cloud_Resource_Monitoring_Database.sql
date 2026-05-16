-- =========================================
-- CLOUD RESOURCE MONITORING DATABASE PROJECT
-- =========================================

CREATE DATABASE cloud_monitoring_system;

USE cloud_monitoring_system;

-- =========================================
-- 1. USERS TABLE
-- =========================================

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    role VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =========================================
-- 2. CLOUD REGIONS TABLE
-- =========================================

CREATE TABLE cloud_regions (
    region_id INT PRIMARY KEY AUTO_INCREMENT,
    region_name VARCHAR(100),
    country VARCHAR(100)
);

-- =========================================
-- 3. SERVERS TABLE
-- =========================================

CREATE TABLE servers (
    server_id INT PRIMARY KEY AUTO_INCREMENT,
    server_name VARCHAR(100),
    ip_address VARCHAR(50),
    operating_system VARCHAR(50),
    status VARCHAR(50),
    region_id INT,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (region_id) REFERENCES cloud_regions(region_id),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- =========================================
-- 4. RESOURCE USAGE TABLE
-- =========================================

CREATE TABLE resource_usage (
    usage_id INT PRIMARY KEY AUTO_INCREMENT,
    server_id INT,
    cpu_usage_percent DECIMAL(5,2),
    memory_usage_percent DECIMAL(5,2),
    storage_usage_percent DECIMAL(5,2),
    network_usage_gb DECIMAL(10,2),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (server_id) REFERENCES servers(server_id)
);

-- =========================================
-- 5. ALERTS TABLE
-- =========================================

CREATE TABLE alerts (
    alert_id INT PRIMARY KEY AUTO_INCREMENT,
    server_id INT,
    alert_type VARCHAR(100),
    alert_message VARCHAR(255),
    severity VARCHAR(50),
    alert_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (server_id) REFERENCES servers(server_id)
);

-- =========================================
-- 6. DOWNTIME LOGS TABLE
-- =========================================

CREATE TABLE downtime_logs (
    downtime_id INT PRIMARY KEY AUTO_INCREMENT,
    server_id INT,
    downtime_start DATETIME,
    downtime_end DATETIME,
    reason VARCHAR(255),

    FOREIGN KEY (server_id) REFERENCES servers(server_id)
);

-- =========================================
-- INSERT DATA INTO USERS
-- =========================================

INSERT INTO users (full_name, email, role) VALUES
('Kasturi Mishra', 'kasturi@gmail.com', 'Cloud Admin'),
('Rahul Sharma', 'rahul@gmail.com', 'DevOps Engineer'),
('Priya Singh', 'priya@gmail.com', 'System Analyst');

-- =========================================
-- INSERT DATA INTO CLOUD REGIONS
-- =========================================

INSERT INTO cloud_regions (region_name, country) VALUES
('Asia East', 'India'),
('US West', 'USA'),
('Europe Central', 'Germany');

-- =========================================
-- INSERT DATA INTO SERVERS
-- =========================================

INSERT INTO servers 
(server_name, ip_address, operating_system, status, region_id, user_id)
VALUES
('Server-A', '192.168.1.10', 'Linux', 'Running', 1, 1),
('Server-B', '192.168.1.11', 'Windows', 'Stopped', 2, 2),
('Server-C', '192.168.1.12', 'Ubuntu', 'Running', 3, 3),
('Server-D', '192.168.1.13', 'Linux', 'Maintenance', 1, 2);

-- =========================================
-- INSERT DATA INTO RESOURCE USAGE
-- =========================================

INSERT INTO resource_usage
(server_id, cpu_usage_percent, memory_usage_percent,
storage_usage_percent, network_usage_gb)
VALUES
(1, 65.50, 70.20, 80.00, 120.50),
(2, 90.00, 88.50, 92.00, 300.00),
(3, 45.00, 50.00, 60.00, 80.25),
(4, 75.25, 68.00, 70.00, 150.75);

-- =========================================
-- INSERT DATA INTO ALERTS
-- =========================================

INSERT INTO alerts
(server_id, alert_type, alert_message, severity)
VALUES
(2, 'CPU High', 'CPU usage exceeded 90%', 'High'),
(2, 'Storage Full', 'Storage reached critical level', 'Critical'),
(4, 'Memory Warning', 'Memory usage above 65%', 'Medium');

-- =========================================
-- INSERT DATA INTO DOWNTIME LOGS
-- =========================================

INSERT INTO downtime_logs
(server_id, downtime_start, downtime_end, reason)
VALUES
(2, '2026-05-10 10:00:00', '2026-05-10 12:00:00', 'System Crash'),
(4, '2026-05-12 01:00:00', '2026-05-12 03:30:00', 'Scheduled Maintenance');

-- =========================================
-- BASIC SELECT QUERIES
-- =========================================

SELECT * FROM users;

SELECT * FROM cloud_regions;

SELECT * FROM servers;

SELECT * FROM resource_usage;

SELECT * FROM alerts;

SELECT * FROM downtime_logs;

-- =========================================
-- JOIN QUERIES
-- =========================================

SELECT 
    s.server_name,
    s.operating_system,
    s.status,
    c.region_name,
    u.full_name
FROM servers s
JOIN cloud_regions c
ON s.region_id = c.region_id
JOIN users u
ON s.user_id = u.user_id;

-- =========================================
-- HIGH CPU USAGE SERVERS
-- =========================================

SELECT 
    s.server_name,
    r.cpu_usage_percent
FROM servers s
JOIN resource_usage r
ON s.server_id = r.server_id
WHERE r.cpu_usage_percent > 80;

-- =========================================
-- HIGH MEMORY USAGE
-- =========================================

SELECT 
    s.server_name,
    r.memory_usage_percent
FROM servers s
JOIN resource_usage r
ON s.server_id = r.server_id
WHERE r.memory_usage_percent > 70;

-- =========================================
-- CRITICAL ALERTS
-- =========================================

SELECT 
    s.server_name,
    a.alert_type,
    a.alert_message,
    a.severity
FROM alerts a
JOIN servers s
ON a.server_id = s.server_id
WHERE severity = 'Critical';

-- =========================================
-- COUNT SERVERS BY STATUS
-- =========================================

SELECT 
    status,
    COUNT(*) AS total_servers
FROM servers
GROUP BY status;

-- =========================================
-- AVERAGE CPU USAGE
-- =========================================

SELECT 
    AVG(cpu_usage_percent) AS average_cpu_usage
FROM resource_usage;

-- =========================================
-- SERVER WITH HIGHEST STORAGE USAGE
-- =========================================

SELECT 
    s.server_name,
    r.storage_usage_percent
FROM servers s
JOIN resource_usage r
ON s.server_id = r.server_id
ORDER BY r.storage_usage_percent DESC
LIMIT 1;

-- =========================================
-- VIEW CREATION
-- =========================================

CREATE VIEW server_monitoring_view AS
SELECT 
    s.server_name,
    s.status,
    r.cpu_usage_percent,
    r.memory_usage_percent,
    r.storage_usage_percent
FROM servers s
JOIN resource_usage r
ON s.server_id = r.server_id;

-- VIEW DATA

SELECT * FROM server_monitoring_view;

-- =========================================
-- STORED PROCEDURE
-- =========================================

DELIMITER //

CREATE PROCEDURE GetServerAlerts()
BEGIN
    SELECT 
        s.server_name,
        a.alert_type,
        a.alert_message,
        a.severity
    FROM alerts a
    JOIN servers s
    ON a.server_id = s.server_id;
END //

DELIMITER ;

-- CALL PROCEDURE

CALL GetServerAlerts();

-- =========================================
-- TRIGGER
-- =========================================

DELIMITER //

CREATE TRIGGER high_cpu_alert
AFTER INSERT ON resource_usage
FOR EACH ROW
BEGIN
    IF NEW.cpu_usage_percent > 85 THEN
        INSERT INTO alerts
        (server_id, alert_type, alert_message, severity)
        VALUES
        (
            NEW.server_id,
            'High CPU Usage',
            'CPU usage exceeded 85%',
            'High'
        );
    END IF;
END //

DELIMITER ;

-- =========================================
-- TEST TRIGGER
-- =========================================

INSERT INTO resource_usage
(server_id, cpu_usage_percent, memory_usage_percent,
storage_usage_percent, network_usage_gb)
VALUES
(1, 95.00, 60.00, 50.00, 100.00);

-- =========================================
-- CHECK ALERTS AFTER TRIGGER
-- =========================================

SELECT * FROM alerts;

-- =========================================
-- SUBQUERY
-- =========================================

SELECT server_name
FROM servers
WHERE server_id IN (
    SELECT server_id
    FROM resource_usage
    WHERE cpu_usage_percent > (
        SELECT AVG(cpu_usage_percent)
        FROM resource_usage
    )
);

-- =========================================
-- INDEX CREATION
-- =========================================

CREATE INDEX idx_server_status
ON servers(status);

CREATE INDEX idx_cpu_usage
ON resource_usage(cpu_usage_percent);

-- =========================================
-- UPDATE QUERY
-- =========================================

UPDATE servers
SET status = 'Running'
WHERE server_id = 2;

-- =========================================
-- DELETE QUERY
-- =========================================

DELETE FROM alerts
WHERE severity = 'Medium';

-- =========================================
-- FINAL REPORT QUERY
-- =========================================

SELECT 
    s.server_name,
    s.status,
    c.region_name,
    r.cpu_usage_percent,
    r.memory_usage_percent,
    r.storage_usage_percent,
    a.alert_type,
    a.severity
FROM servers s
LEFT JOIN cloud_regions c
ON s.region_id = c.region_id
LEFT JOIN resource_usage r
ON s.server_id = r.server_id
LEFT JOIN alerts a
ON s.server_id = a.server_id;