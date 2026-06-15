USE company_db;
SELECT 
    D.Dname AS [Department Name],
    COUNT(E.Ssn) AS [Total Employees],
    SUM(E.Salary) AS [Total Monthly Budget],
    AVG(E.Salary) AS [Average Employee Salary]
FROM DEPARTMENT D
JOIN EMPLOYEE E ON D.Dnumber = E.Dno
GROUP BY D.Dname
ORDER BY [Total Monthly Budget] DESC;

SELECT 
    E.Fname + ' ' + E.Lname AS [Employee Name],
    P.Pname AS [Project Name],
    W.Hours AS [Hours Worked],
    CASE 
        WHEN W.Hours >= 35 THEN 'High Commitment (Overtime)'
        WHEN W.Hours >= 20 THEN 'Standard Commitment'
        ELSE 'Part-Time / Low Hours'
    END AS [Work Status]
FROM EMPLOYEE E
JOIN WORKS_ON W ON E.Ssn = W.Essn
JOIN PROJECT P ON W.Pno = P.Pnumber;

SELECT 
    D.Dname AS [Department Name],
    E.Fname + ' ' + E.Lname AS [Manager Name],
    D.Mgr_start_date AS [Management Start Date],
    S.Annual_Salary AS [Manager Annual Salary]
FROM DEPARTMENT D
JOIN EMPLOYEE E ON D.Mgr_ssn = E.Ssn
JOIN SALARIED_EMPLOYEE S ON E.Ssn = S.Ssn;