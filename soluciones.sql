#EJERCICIO 1 Y 2 
DELIMITER //


CREATE OR REPLACE PROCEDURE p_end_contract(p_employee INT, p_end_date DATE)
BEGIN 
	DECLARE v_boss_id INT;
	DECLARE v_end_date DATE;
	DECLARE v_start_date DATE;
	DECLARE v_num_employees INT;
	
	
	DECLARE EXIT HANDLER FOR SQLEXCEPTION
	BEGIN 
		ROLLBACK;
		RESIGNAL;
	END;
	
	START TRANSACTION;
	
	SELECT COUNT (*)
	INTO v_num_employees
	FROM employees
	WHERE employee_id = p_employee_id;
	
	IF v_num_employees = 0 THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT ='El empleado no existe';
	END IF;
	
	
	
	SELECT boss_id, end_date, start_date
	INTO v_boss_is, v_end_date, v_start_date
	FROM employees
	WHERE employee_id =p_employee_id;
	
	IF v_end_date IS NOT NULL THEN
		SIGNAL SQLSTATE '45000'
		SET MESSAGE_TEXT ='El empleado ya ha terminado su contrato';
	END IF;
	
	IF p_end_date IS NULL OR p_end_date<= v_start_date THEN 
		SIGNAL SQLSATET '45000'
		SET MESSAGE_TEST='La fecha fin debe ser posterior a la fecha de inicio';
	END IF;
	
	
	UPDATE employees
	SET end_date= p_end_date
	WHERE employee_is= p_employee_id;
	
	UPDATE employees
	SET boss_id= v_boss_id
	WHERE boss_id= p_employee_id
		AND  end_date IS NULL;
		
	COMMIT;
	
END // 
DELIMITER ;
	
	