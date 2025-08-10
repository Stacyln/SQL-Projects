-- creating database --
CREATE DATABASE Hospital;

-- selecting patient table --
SELECT *
FROM patient_information;

-- selecting diagnosis table --
SELECT *
FROM diagnosis_information;

-- 1.  List all patients diagnosed with 'Cancer' sorted by treatment_cost (highest first) --
 SELECT p.patient_id, p.first_name, p.last_name, d.diagnosis, d.diagnosis_id, D.treatment_cost
 FROM patient_information AS p
 JOIN diagnosis_information AS d ON d.patient_id = p.patient_id
 WHERE d.diagnosis = "Cancer"
 ORDER BY d.treatment_cost DESC;
 
 -- 2.  Get the count of diagnoses per department --
 SELECT department, COUNT(department)
 FROM diagnosis_information
 GROUP BY department;
 
 -- average treatment cost --
 SELECT AVG(treatment_cost)
 FROM diagnosis_information;
 
 -- 3. Find departments where the average treatment_cost is greater than 3000 --
 SELECT department, AVG(treatment_cost)
 FROM diagnosis_information
 GROUP BY department;
 
 SELECT department, AVG(treatment_cost)
 FROM diagnosis_information
 GROUP BY department
 HAVING AVG(treatment_cost) > 3000;
 
 -- 4. Show patients who have had more than 3 diagnoses. --
 SELECT p.first_name, COUNT(d.diagnosis_id)
 FROM patient_information AS p
 LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 GROUP BY p.first_name
 HAVING COUNT(d.diagnosis_id) > 3;
 
 -- 5.Retrieve patients whose patient_id exists in the diagnosis table for the 'Neurology' department--
 SELECT p.patient_id, p.first_name, d.department
 FROM patient_information AS p
 INNER JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 WHERE d.department = "Neurology";
 
 -- 6. Create a column that categorizes treatment_cost as 'Low' (<1000), 'Medium' (1000–3000), or 'High' (>3000).--
 SELECT diagnosis, treatment_cost,
	CASE
		WHEN treatment_cost < 1000 THEN "Low"
        WHEN treatment_cost BETWEEN 1000 AND 3000 THEN "Medium"
        WHEN treatment_cost > 3000 THEN "High"
        END AS treatment_category
 FROM diagnosis_information;
 
 -- 7.  List patient names and their most recent diagnosis. --
 SELECT p.first_name, p.last_name, d.diagnosis, d.diagnosis_date
 FROM patient_information AS p
 LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
 ORDER BY d.diagnosis_date DESC;

-- 8. Find the average cost of treatment per severity level.--
SELECT severity,AVG(treatment_cost)
FROM diagnosis_information
GROUP BY severity
HAVING AVG(treatment_cost);

-- 9. Get a list of all patients and include a column showing how many times they've been diagnosed.--
SELECT  p.first_name, COUNT(d.diagnosis)
FROM patient_information AS p
LEFT JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
GROUP BY p.first_name
HAVING COUNT(d.diagnosis);

-- 10. List all patients who have never been diagnosed.--
SELECT  p.first_name, COUNT(d.diagnosis)
FROM patient_information AS p
INNER JOIN diagnosis_information AS d ON p.patient_id = d.patient_id
GROUP BY p.first_name
HAVING COUNT(treatment_cost) = 0;

 
 

