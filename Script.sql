--select sql_text, sql_id, child_number, hash_value, address, executions from v$sql where upper(sql_text) like '%TITASDOMESTIC.CUSTOMERS%';
-- 
-- 
--Always keep this in mind and try to write SQL that takes advantage of bind variables AND uses exactly the same SQL
--variable v_dept number
--exec :v_dept := 10
--select * from employees where department_id = :v_dept;

@set customerId = 21
SELECT c.id, c.FULL_NAME FROM TITASDOMESTIC.CUSTOMERS c WHERE c.ID = :customerID;


SELECT :first_parameter FROM TITASDOMESTIC.CUSTOMERS c WHERE c.FULL_NAME = :second_parameter;



SELECT 
	CUSTOMER_CODE,
	FULL_NAME,
	NID,
	FATHERS_NAME,
	MOTHERS_NAME,
	CONNECTION_ADDRESS,
	CONNECTION_STATUS,
	COMMISSIONING_DATE,
	PHONE_CELL
FROM TITASDOMESTIC.CUSTOMERS
WHERE
    NID like '%' || :NID || '%' OR
--    OR TIN_NO LIKE '%333814882084%'
--    PASSPORT LIKE '%OC4250263%'    
	LOWER(FULL_NAME) LIKE '%' || LOWER(:FULL_NAME) || '%'
--	AND LOWER(FATHERS_NAME) LIKE LOWER('%SHAMSUDDIN%')
ORDER BY FULL_NAME