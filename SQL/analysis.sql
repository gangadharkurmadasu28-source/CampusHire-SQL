-- =====================================================
-- CampusHire — Placement Risk & Employability Analytics
-- Author : Gangadhar Kurmadasu
-- Dataset: College Student Placement Factors (Kaggle, sahilislam007)
--          10,000 students · 100 colleges · public educational dataset
-- Goal   : Identify which factors drive student placement,
--          and flag at-risk students for a placement cell to act on.
-- =====================================================


USE campushire;

-- =========================================================
-- 1. OVERALL PLACEMENT RATE
-- =========================================================
SELECT
    placement,
    COUNT(*) AS total_students,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM students),2) AS placement_rate
FROM students
GROUP BY placement;

-- Insight: Only 16.59% of students were placed (1,659 of 10,000) — a low base rate.


-- =========================================================
-- 2. PLACEMENT RATE BY COLLEGE
-- =========================================================

SELECT
    college_id,
    COUNT(*) AS total_students,
    SUM(placement = 'Yes') AS placed_students,
    ROUND(SUM(placement = 'Yes') * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY college_id
ORDER BY placement_rate DESC;

-- Insight: Placement rate ranges from ~8% to ~26% across 100 colleges — roughly a 3x gap.

-- =========================================================
-- 3. PLACEMENT VS INTERNSHIP EXPERIENCE
-- =========================================================

SELECT
    internship_experience,
    COUNT(*) AS total_students,
    SUM(placement = 'Yes') AS placed_students,
    ROUND(SUM(placement = 'Yes') * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY internship_experience;

-- Insight: Internship experience shows almost NO effect (No: 16.8% vs Yes: 16.3%).


-- =========================================================
-- 4. PLACEMENT VS CGPA
-- =========================================================

SELECT
    CASE
        WHEN cgpa < 6 THEN 'Below 6'
        WHEN cgpa >= 6 AND cgpa < 7 THEN '6-7'
        WHEN cgpa >= 7 AND cgpa < 8 THEN '7-8'
        WHEN cgpa >= 8 AND cgpa < 9 THEN '8-9'
        ELSE '9 and above'
    END AS cgpa_range,
    COUNT(*) AS total_students,
    SUM(placement = 'Yes') AS placed_students,
    ROUND(SUM(placement = 'Yes') * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY cgpa_range
ORDER BY MIN(cgpa);

-- Insight: Sharp jump at CGPA 8 — below 8 ~5% placed, 8 and above ~33% (~7x higher).


-- =========================================================
-- 5. PLACEMENT VS PROJECTS COMPLETED
-- =========================================================

SELECT 
    projects_completed,
    COUNT(*) AS total_students,
    SUM(placement = 'Yes') AS placed_students,
    ROUND(SUM(placement = 'Yes') * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY projects_completed
ORDER BY projects_completed;

-- Insight: Threshold at 2 projects — 0–1 projects ~2%, 2+ projects ~23%, then it plateaus.

-- =========================================================
-- 6. PLACEMENT VS COMMUNICATION SKILLS
-- =========================================================

SELECT 
    communication_skills,
    COUNT(*) AS total_students,
    SUM(placement = 'Yes') AS placed_students,
    ROUND(SUM(placement = 'Yes') * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY communication_skills
ORDER BY communication_skills;

-- Insight: Cliff at communication level 8 — below 8 ~6%, 8+ ~39% (the strongest single factor).

-- =========================================================
-- 7. STUDENT RISK CLASSIFICATION
-- =========================================================

SELECT 
    CASE
        WHEN cgpa >= 8 AND communication_skills >= 8 AND projects_completed >= 2 THEN 'Low Risk'
        WHEN cgpa < 8 AND communication_skills < 8 AND projects_completed < 2 THEN 'High Risk'
        ELSE 'Medium Risk'
    END AS risk_category,
    COUNT(*) AS total_students,
    SUM(placement = 'Yes') AS placed_students,
    ROUND(SUM(placement = 'Yes') * 100.0 / COUNT(*), 2) AS placement_rate
FROM students
GROUP BY risk_category;

-- Insight: Combined model separates cleanly — Low Risk 99.65% placed, Medium 10.2%, High Risk 0%.