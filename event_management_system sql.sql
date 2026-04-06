CREATE DATABASE event_management_system;
USE event_management_system;
CREATE TABLE  venues (
     venue_id INT PRIMARY KEY AUTO_INCREMENT,
	 venue_name VARCHAR(100) NOT NULL,
     location VARCHAR(150) NOT NULL,
	 capacity INT NOT NULL
);
SHOW TABLES;
CREATE TABLE events (
      event_id INT PRIMARY KEY AUTO_INCREMENT,
      event_name VARCHAR(100) NOT NULL,
      event_date DATE NOT NULL,
      event_time TIME NOT NULL,
      venue_id INT,
      organiZer_name VARCHAR(100),
      FOREIGN KEY(venue_id) REFERENCES venues(venue_id)
);

CREATE TABLE tickets (
      ticket_id INT PRIMARY KEY AUTO_INCREMENT,
      event_id INT,
      participants_id INT,
      ticket_type  VARCHAR(50),
      price DECIMAL(10,2),
      booking_dates DATE,
      FOREIGN KEY (event_id) REFERENCES events(event_id),
      FOREIGN KEY (participants_id) REFERENCES participants(participant_id)
);
DROP TABLE participants;
DROP TABLE IF EXISTS tickets;
CREATE TABLE participants (
      participants_id INT PRIMARY KEY AUTO_INCREMENT,
      full_name VARCHAR(100) NOT NULL,
      email VARCHAR(100) UNIQUE NOT NULL,
      phone VARCHAR(15)
);
CREATE TABLE tickets (
      ticket_id INT PRIMARY KEY AUTO_INCREMENT,
      event_id INT,
      participants_id INT,
      ticket_type VARCHAR(50),
      price DECIMAL(10,2),
      booking_date DATE,
      FOREIGN KEY (event_id) REFERENCES EVENTS(event_id),
      FOREIGN KEY (participants_id) REFERENCES participants(participants_id)
);
CREATE TABLE schedules (
      schedule_id INT PRIMARY KEY AUTO_INCREMENT,
      event_id INT,
      activity_name VARCHAR(100) NOT NULL,
      activity_time TIME NOT NULL,
      speaker_name VARCHAR(100),
      FOREIGN KEY (event_id) REFERENCES events(event_id)
);
SHOW TABLES;
INSERT INTO venues (venue_name,location,capacity)
values
('City Hall' ,'Ludhiana' , 500),
('Grand Palace','Jalandhar', 300),
('open air arena','chandigarh',1000);
SELECT * FROM venues;
INSERT INTO events (event_name, event_date, event_time, venue_id, organizer_name)
values
('Tech conference 2026','2026-05-10','10:00:00', 1,'Aman sharma'),
('music fest 2026','2026-06-15','18:00:00',3,'Riya kapoor'),
('Business Seminar','2026-07-20','11:00:00',2,'Kran mehta');
SELECT*FROM events;
INSERT INTO participants (full_name,email,phone)
VALUES
('Amanpreet kaur','aman@example.com','9875325349'),
('Inderjit singh','inderjit20@example.com','7393038470'),
('Simran kaur', 'simran789@example.com','5637390648'),
('Arjun verma','arjun@example.com','3537680837');
DELETE FROM participants;
INSERT INTO participants(full_name,email,phone)
VALUES
('Amanpreet kaur','aman1@example.com','9875325349'),
('Inderjit singh','inderjit2@example.com','7393038470'),
('Simran kaur', 'simran3@example.com','5637390648'),
('Arjun verma','arjun4@example.com','3537608378');
SELECT* FROM participants;
DELETE FROM participants;
DELETE FROM participants WHERE participants_id > 0;
INSERT INTO participants(full_name,email,phone)
VALUES
('Amanpreet kaur','aman1@example.com','9875325349'),
('Inderjit singh','inderjit2@example.com','7393038470'),
('Simran kaur', 'simran3@example.com','5637390648'),
('Arjun verma','arjun4@example.com','3537608378');
SELECT* FROM participants;
INSERT INTO tickets (event_id,participants_id,ticket_type,price,booking_date)
VALUES
(1,1,'VIP',2500.00,'2026-04-01'),
(1,2,'Standard',1500.00,'2026-04-02'),
(2,3,'VIP',300.00,'2026-04-05'),
(3,4,'Standard',1200.00,2026-04-07);

Drop TABLE tickets;
USE event_management_system;
SHOW TABLES;
CREATE TABLE tickets (
      ticket_id INT PRIMARY KEY AUTO_INCREMENT,
      event_id INT,
      participant_id INT,
      ticket_type VARCHAR(50),
      price DECIMAL(10,2),
      booking_date DATE ,
      FOREIGN KEY(event_id) REFERENCES events(event_id),
      FOREIGN KEY(participant_id) REFERENCES participants(participant_id)
      );
	  DESC participants;
      DROP TABLE IF EXISTS participants;
	  SHOW TABLES;
      CREATE TABLE participants (
      participant_id INT PRIMARY KEY AUTO_INCREMENT,
      full_name VARCHAR(100) NOT NULL,
      email VARCHAR(100) UNIQUE NOT NULL,
      phone VARCHAR(15)
      );
      CREATE TABLE tickets (
      ticket_id INT PRIMARY KEY AUTO_INCREMENT,
      event_id INT,
      participant_id INT,
      ticket_type VARCHAR(50),
      price DECIMAL(10,2),
      booking_date DATE ,
      FOREIGN KEY(event_id) REFERENCES events(event_id),
      FOREIGN KEY(partcicpant_id) REFERENCES participants(participant_id)
      );
	
      use event_management_system;
      CREATE TABLE payments (
      payment_id INT PRIMARY KEY AUTO_INCREMENT,
      ticket_id INT,
      amount DECIMAL(10,2),
      payment_date DATE,
      payment_method VARCHAR(50),
      payment_status VARCHAR(50),
      FOREIGN KEY(ticket_id) REFERENCES tickets(ticket_id)
      );
      SHOW TABLES;
      INSERT INTO participants( full_name,email,phone)
      values
      ('Amanpreet kaur', 'aman1@example.com','9876543210'),
      ('Inderjit singh','inderjit2@example.com','1234567890'),
      ('Simranjit kaur','simran3@example.com','6789054321'),
      ('Arjun Verma','arjun4@example.com','5432167890');
      
      INSERT INTO tickets (event_id, participant_id, ticket_type, price, booking_date)
      VALUES
      (1, 1, 'VIP', 2500.00, '2026-04-01'),
      (1, 2, 'Standard', 1500.00, '2026-04-02'),
      (2, 3, 'VIP', 3000.00, '2026-04-05'),
      (3, 4, 'Standard', 1200.00, '2026-04-07');
      
	 INSERT INTO payments (ticket_id, amount, payment_date, payment_method, payment_status)
     VALUES
     (1, 2500.00, '2026-04-01', 'UPI', 'Paid'),
     (2, 1500.00, '2026-04-02', 'Card', 'Paid'),
     (3, 3000.00, '2026-04-05', 'Cash', 'Paid'),
     (4, 1200.00, '2026-04-07', 'UPI', 'Pending');
     INSERT INTO schedules (event_id, activity_name, activity_time, speaker_name)
     VALUES
     (1, 'Opening Ceremony', '10:00:00', 'Aman Sharma'),
     (1, 'AI Workshop', '11:30:00', 'Dr. Neha Gupta'),
     (2, 'Live Band Performance', '18:30:00', 'Rock Beats'),
     (3, 'Startup Funding Session', '11:30:00', 'Karan Mehta');
     SELECT*FROM schedules;
     SELECT e.event_name, v.venue_name
     FROM events e
	JOIN venues v ON e.venue_id = v.venue_id;
    SELECT p.full_name, t.ticket_type
    FROM participants p
    JOIN tickets t ON p.participant_id = t.participant_id;
    SELECT event_id, COUNT(ticket_id) AS total_tickets
    FROM tickets
    GROUP BY event_id;
    SELECT SUM(amount) AS total_revenue
    FROM payments;
    
    SHOW TABLES;
DESC venues;
DESC events;
DESC participants;
DESC tickets;
DESC payments;
DESC schedules;

SELECT * FROM venues;
SELECT * FROM events;
SELECT * FROM participants;
SELECT *FROM tickets;
SELECT*FROM payments;
SELECT * FROM schedules;
