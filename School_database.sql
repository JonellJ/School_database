DELIMITER //

CREATE PROCEDURE AddTeacher(
    IN p_TeachID CHAR(5),
    IN p_TeachFirstname VARCHAR(20),
    IN p_TeachLastName VARCHAR(20),
    IN p_TeachSalary DECIMAL(10,2)
)
BEGIN
    -- Insert a new teacher into the Teacher table
    INSERT INTO Teacher (TeachID, TeachFirstname, TeachLastName, TeachSalary)
    VALUES (p_TeachID, p_TeachFirstname, p_TeachLastName, p_TeachSalary);
END //

DELIMITER ;

CALL AddTeacher('T033', 'John', 'Doe', 55000.00);
SELECT * FROM Teacher WHERE TeachID = 'T002';

