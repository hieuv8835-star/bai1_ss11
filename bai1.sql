DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE v_status VARCHAR(20);

    SELECT status INTO v_status
    FROM Appointments
    WHERE appointment_id = p_appointment_id;

    IF v_status = 'Pending' THEN
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;

        SELECT 'Appointment cancelled successfully' AS message;
    ELSE
        SELECT 'Cannot cancel. Appointment is not in Pending state' AS message;
    END IF;

END //

DELIMITER ;