USE campushire;

DROP TABLE IF EXISTS raw_data;

CREATE TABLE raw_data (
    college_id VARCHAR(10),
    iq INT,
    prev_sem_result DECIMAL(4,2),
    cgpa DECIMAL(4,2),
    academic_performance INT,
    internship_experience VARCHAR(3),
    extra_curricular_score INT,
    communication_skills INT,
    projects_completed INT,
    placement VARCHAR(3)
);

LOAD DATA LOCAL INFILE 'C:/Users/HP/Downloads/Campushire-SQL/data/college_student_placement_dataset.csv'
INTO TABLE raw_data
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;