CREATE VIEW Reception_Patient_View AS
SELECT 
    Patient_ID,
    Full_Name,
    Age,
    Room_Number
FROM Patients
WITH CHECK OPTION;

-- 2. Kiểm tra View
SELECT * FROM Reception_Patient_View;

-- 3. Thử cập nhật tuổi hợp lệ (phải thành công)
UPDATE Reception_Patient_View 
SET Age = 25 
WHERE Patient_ID = 1;

-- 4. Thử cập nhật tuổi không hợp lệ (phải bị chặn)
UPDATE Reception_Patient_View 
SET Age = -5 
WHERE Patient_ID = 1;