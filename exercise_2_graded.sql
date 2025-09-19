/* Create a table medication_stock in your Smart Old Age Home database. The table must have the following attributes:
 1. medication_id (integer, primary key)
 2. medication_name (varchar, not null)
 3. quantity (integer, not null)
 Insert some values into the medication_stock table. 
 Practice SQL with the following:
 */

 -- Q!: List all patients name and ages 


 -- Q2: List all doctors specializing in 'Cardiology'


 
 -- Q3: Find all patients that are older than 80




-- Q4: List all the patients ordered by their age (youngest first)




-- Q5: Count the number of doctors in each specialization



-- Q6: List patients and their doctors' names



-- Q7: Show treatments along with patient names and doctor names



-- Q8: Count how many patients each doctor supervises



-- Q9: List the average age of patients and display it as average_age



-- Q10: Find the most common treatment type, and display only that



-- Q11: List patients who are older than the average age of all patients



-- Q12: List all the doctors who have more than 5 patients




-- Q13: List all the treatments that are provided by nurses that work in the morning shift. List patient name as well. 




-- Q14: Find the latest treatment for each patient



-- Q15: List all the doctors and average age of their patients



-- Q16: List the names of the doctors who supervise more than 3 patients



-- Q17: List all the patients who have not received any treatments (HINT: Use NOT IN)




-- Q18: List all the medicines whose stock (quantity) is less than the average stock




-- Q19: For each doctor, rank their patients by age



-- Q20: For each specialization, find the doctor with the oldest patient


CREATE TABLE medication_stock (
    medication_id SERIAL PRIMARY KEY,
    medication_name VARCHAR(100) NOT NULL,
    quantity INT NOT NULL
);


INSERT INTO medication_stock (medication_name, quantity) VALUES
('Aspirin', 100),
('Metformin', 80),
('Lisinopril', 50),
('Atorvastatin', 70),
('Paracetamol', 200),
('Insulin', 40);

-- Q1: List all patients name and ages
SELECT name, age
FROM patients;

-- Q2: List all doctors specializing in 'Cardiology'
SELECT name
FROM doctors
WHERE specialization = 'Cardiology';

-- Q3: Find all patients that are older than 80
SELECT name, age
FROM patients
WHERE age > 80;

-- Q4: List all the patients ordered by their age (youngest first)
SELECT name, age
FROM patients
ORDER BY age ASC;

-- Q5: Count the number of doctors in each specialization
SELECT specialization, COUNT(*) AS doctor_count
FROM doctors
GROUP BY specialization;

-- Q6: List patients and their doctors' names
SELECT p.name AS patient_name, d.name AS doctor_name
FROM patients p
JOIN doctors d ON p.doctor_id = d.doctor_id;

-- Q7: Show treatments along with patient names and doctor names
SELECT t.treatment_type, t.treatment_time, p.name AS patient_name, d.name AS doctor_name
FROM treatments t
JOIN patients p ON t.patient_id = p.patient_id
JOIN doctors d ON p.doctor_id = d.doctor_id;

-- Q8: Count how many patients each doctor supervises
SELECT d.name AS doctor_name, COUNT(p.patient_id) AS patient_count
FROM doctors d
LEFT JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY d.name;

-- Q9: List the average age of patients and display it as average_age
SELECT AVG(age) AS average_age
FROM patients;

-- Q10: Find the most common treatment type, and display only that
SELECT treatment_type
FROM treatments
GROUP BY treatment_type
ORDER BY COUNT(*) DESC
LIMIT 1;

-- Q11: List patients who are older than the average age of all patients
SELECT name, age
FROM patients
WHERE age > (SELECT AVG(age) FROM patients);

-- Q12: List all the doctors who have more than 5 patients
SELECT d.name
FROM doctors d
JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY d.name
HAVING COUNT(p.patient_id) > 5;

-- Q13: List all the treatments that are provided by nurses that work in the morning shift. List patient name as well.
SELECT t.treatment_type, t.treatment_time, p.name AS patient_name, n.name AS nurse_name
FROM treatments t
JOIN nurses n ON t.nurse_id = n.nurse_id
JOIN patients p ON t.patient_id = p.patient_id
WHERE n.shift = 'Morning';

-- Q14: Find the latest treatment for each patient
SELECT DISTINCT ON (t.patient_id) t.treatment_id, t.treatment_type, t.treatment_time, p.name AS patient_name
FROM treatments t
JOIN patients p ON t.patient_id = p.patient_id
ORDER BY t.patient_id, t.treatment_time DESC;

-- Q15: List all the doctors and average age of their patients
SELECT d.name AS doctor_name, AVG(p.age) AS avg_patient_age
FROM doctors d
JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY d.name;

-- Q16: List the names of the doctors who supervise more than 3 patients
SELECT d.name
FROM doctors d
JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY d.name
HAVING COUNT(p.patient_id) > 3;

-- Q17: List all the patients who have not received any treatments (HINT: Use NOT IN)
SELECT name
FROM patients
WHERE patient_id NOT IN (SELECT patient_id FROM treatments);

-- Q18: List all the medicines whose stock (quantity) is less than the average stock
SELECT medication_name, quantity
FROM medication_stock
WHERE quantity < (SELECT AVG(quantity) FROM medication_stock);

-- Q19: For each doctor, rank their patients by age
SELECT d.name AS doctor_name, p.name AS patient_name, p.age,
       RANK() OVER (PARTITION BY d.doctor_id ORDER BY p.age DESC) AS age_rank
FROM doctors d
JOIN patients p ON d.doctor_id = p.doctor_id;

-- Q20: For each specialization, find the doctor with the oldest patient
SELECT specialization, d.name AS doctor_name, MAX(p.age) AS oldest_patient_age
FROM doctors d
JOIN patients p ON d.doctor_id = p.doctor_id
GROUP BY specialization, d.name
HAVING MAX(p.age) = (
    SELECT MAX(p2.age)
    FROM patients p2
    JOIN doctors d2 ON p2.doctor_id = d2.doctor_id
    WHERE d2.specialization = d.specialization
);




