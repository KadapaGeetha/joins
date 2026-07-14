use geethadb;
# tasks
# WAQTD emp name and dname for all the employees who are working as salesman dept
#in 30.

select e.ename, d.dname 
from employee e inner join dept d
on e.deptno=d.deptno
where e.job="sales" and d.deptno=30;

#WAQTD emp name, job, deptno, and location of all the emp in sales.

select e.ename,e.job,e.deptno,d.loc
from employee e inner join dept d
on e.deptno=d.deptno
where d.dname="sales";

#WAQTD ename, dname, sal for all the employees who’s salary is more than miller and less
#then king.

select e.ename,d.dname,e.sal
from employee e inner join dept d
on e.deptno=d.deptno
where e.sal > (select sal from employee where ename ="miller")and e.sal <(select sal from employee where ename = "king");

#WAQTD no. of employees working in new york.

select count(*) as no_of_employees
from employee e inner join dept d
on e.deptno=d.deptno
where d.loc='newyork';

#List all employees with their department names.

select e.ename,d.dname
from employee e inner join dept d
on e.deptno = d.deptno;

#List the highest-paid employee in each department.

SELECT e.ename, e.deptno, e.sal
FROM employee e
WHERE e.sal = (
    SELECT MAX(sal)
    FROM employee
    WHERE deptno = e.deptno
);

#List employees along with their department name, sorted by salary descending.

SELECT e.ename, d.dname, e.sal
FROM employee e
INNER JOIN dept d
ON e.deptno = d.deptno
ORDER BY e.sal DESC;

#List employees and their department names where employees have the same job title as
#someone in a different department.
SELECT DISTINCT e1.ename, d.dname, e1.job
FROM employee e1
JOIN employee e2
ON e1.job = e2.job
AND e1.deptno <> e2.deptno
JOIN dept d
ON e1.deptno = d.deptno;

#List all departments name along with who hired first

SELECT d.dname, e.ename, e.hiredate
FROM employee e
JOIN dept d
ON e.deptno = d.deptno
WHERE e.hiredate = (
    SELECT MIN(hiredate)
    FROM employee
    WHERE deptno = e.deptno
);

#display employee student details

SELECT ename AS name, 'EMPLOYEE' AS type
FROM employee
UNION
SELECT name, 'STUDENT'
FROM students;











