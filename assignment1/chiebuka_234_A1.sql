--Chiebuka Onyejesi Healthtoy assignment 1

DROP TABLE IF EXISTS lab_results;
DROP TABLE IF EXISTS visits;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    full_name TEXT NOT NULL,
    age INT NOT NULL CHECK (age >= 0),
    gender TEXT NOT NULL CHECK (gender IN ('Male', 'Female')),
    city TEXT NOT NULL
);

CREATE TABLE visits (
    visit_id INT PRIMARY KEY,
    user_id INT NOT NULL,
    visit_type TEXT,
    provider_name TEXT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE lab_results (
    lab_id INT PRIMARY KEY,
    visit_id INT NOT NULL,
    test_name TEXT NOT NULL,
    result_value TEXT NOT NULL,
    unit TEXT NOT NULL,
    test_date DATE NOT NULL,
    FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

INSERT INTO users (user_id, full_name, age, gender, city) VALUES
(1, 'Humphrey Manda', 25, 'Male', 'Lusaka'),
(2, 'Chiebuka Onyejesi', 23, 'Male', 'Nairobi'),
(3, 'Chidinma Nwankwo', 22, 'Female', 'Kampala'),
(4, 'Ifeoma Okeke', 24, 'Female', 'Abuja'),
(5, 'Okechukwu Eze', 26, 'Male', 'Lagos');

INSERT INTO visits (visit_id, user_id, visit_type, provider_name) VALUES
(1, 1, 'Consultation', 'Dr. John Doe'),
(2, 2, 'Consultation', 'Dr. Jane Smith'),
(3, 3, 'Consultation', 'Dr. Jim Beam'),
(4, 4, 'Consultation', 'Dr. Jill Johnson'),
(5, 5, 'Consultation', 'Dr. John Doe');

INSERT INTO lab_results (lab_id, visit_id, test_name, result_value, unit, test_date) VALUES
(1, 1, 'Blood Test', '150', 'mg/dL', '2026-01-29'),
(2, 2, 'Urine Test', '100', 'mg/dL', '2026-01-29'),
(3, 3, 'Blood Test', '150', 'mg/dL', '2026-01-29'),
(4, 4, 'Urine Test', '100', 'mg/dL', '2026-01-29'),
(5, 5, 'Blood Test', '150', 'mg/dL', '2026-01-29');

--Query 1: Get all users who are 25 years old or older
SELECT * FROM users;
SELECT * FROM visits;
SELECT * FROM lab_results;
SELECT full_name FROM users WHERE age >= 25;
