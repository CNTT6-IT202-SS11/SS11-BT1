



-- Đoạn mã nguồn hiện tại đang chạy trên Database
DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

UPDATE Appointments
SET status = 'Cancelled'
WHERE appointment_id = p_appointment_id;
END //

DELIMITER ;


-- Lịch khám 105 vốn có trạng thái 'Completed'
CALL CancelAppointment(105);
-- Kiểm tra lại để thấy sự sai lệch dữ liệu
SELECT * FROM Appointments WHERE appointment_id = 105;
-- Thủ tục cũ chỉ lọc theo ID mà không kiểm tra trạng thái hiện tại của lịch khám. Điều này dẫn đến việc hệ 
-- thống cho phép hủy cả những lịch đã hoàn tất (Completed), vi phạm quy tắc chỉ được hủy lịch đang ở trạng thái Pending.

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN

    UPDATE Appointments
    SET status = 'Cancelled'
    WHERE appointment_id = p_appointment_id 
      AND status = 'Pending';
      
END //

DELIMITER ;
CALL CancelAppointment(105);