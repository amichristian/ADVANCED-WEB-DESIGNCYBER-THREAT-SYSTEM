
CREATE DATABASE Cyber_ThreatNotification;
USE Cyber_ThreatNotification;


CREATE TABLE  Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL
);


CREATE TABLE ThreatSources (
    source_id INT AUTO_INCREMENT PRIMARY KEY,
    ip_address VARCHAR(45) NOT NULL,
    threat_type VARCHAR(100) NOT NULL,
    description TEXT,
    threat_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


CREATE TABLE  ThreatNotifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    source_id INT,
    status VARCHAR(50) DEFAULT 'new',   -- new, in-progress, resolved
    severity VARCHAR(50) DEFAULT 'medium', -- low, medium, high
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (source_id) REFERENCES ThreatSources(source_id)
);


INSERT INTO Users (username, email) VALUES
('admin', 'admin@example.com'),
('hod', 'tuyisenge@gmail.com'),
('finance', 'clarise@gmail.com'),
('lecturer', 'ami@gmail.com');


INSERT INTO ThreatSources (ip_address, threat_type, description, threat_time) VALUES
('192.168.1.1', 'Malware', 'Detected malware activity', '2025-10-20 10:00:00'),
('192.168.1.2', 'Phishing', 'Suspicious phishing email reported', '2025-10-21 11:30:00'),
('192.168.1.3', 'DDoS', 'Distributed Denial of Service attack detected', '2025-10-22 12:45:00'),
('192.168.1.4', 'Ransomware', 'Ransomware activity detected', '2025-10-23 14:00:00');


INSERT INTO ThreatNotifications (user_id, source_id, status, severity) VALUES
(1, 1, 'new', 'high'),
(2, 2, 'in-progress', 'medium'),
(3, 3, 'resolved', 'high'),
(4, 4, 'new', 'high');


CREATE VIEW RecentThreats AS
SELECT 
    tn.notification_id,
    u.username,
    ts.ip_address,
    ts.threat_type,
    ts.description,
    ts.threat_time,
    tn.status,
    tn.severity
FROM ThreatNotifications tn
JOIN Users u ON tn.user_id = u.user_id
JOIN ThreatSources ts ON tn.source_id = ts.source_id
ORDER BY ts.threat_time DESC;
