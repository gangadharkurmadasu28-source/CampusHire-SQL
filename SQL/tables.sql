USE campushire;

CREATE TABLE colleges (
    college_id VARCHAR(10) PRIMARY KEY
);

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    college_id VARCHAR(10) NOT NULL,
    iq INT NOT NULL,
    prev_sem_result DECIMAL(4,2) NOT NULL,
    cgpa DECIMAL(4,2) NOT NULL,
    academic_performance INT NOT NULL,
    internship_experience ENUM('Yes', 'No') NOT NULL,
    extra_curricular_score INT NOT NULL,
    communication_skills INT NOT NULL,
    projects_completed INT NOT NULL,
    placement ENUM('Yes', 'No') NOT NULL,

    FOREIGN KEY (college_id)
        REFERENCES colleges(college_id)
);


SELECT * FROM students;