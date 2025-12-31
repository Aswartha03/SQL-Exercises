Table Name : Employees with columns  FirstName, LastName, Age, Salary, Title ;

-- Basic 'Select' exercises  :  
1.	Select firstname, lastname, title, age, salary  for everyone in your employee table.
    Query : Select * From Employees ;

2.	Select firstname, age and salary for everyone in your employee table.
    Query : Select firstname,age,salary From Employees; 

3.	Select firstname and display as 'Name' for everyone in your employee table
    Query : Select firstname as Name From Employees;

4.	Select firstname and lastname as 'Name' for everyone. Use " " (space) to separate firstname and last.
    Query : Select firstname + ' ' + lastname  as Name From Employees ;

-- Using 'where' clause
5.	Select all columns for everyone with a salary over  38000. 
    Query : Select * From Employees 
            Where salary > 38000;

6.	Select first and last names for everyone thats under  24 years old. 
    Query : SELECT FirstName , LastName 
            FROM Employees 
            Where Age < 24;

7.	Select first name, last name, and salary for anyone with "Programmer" in their title. 
    Query : Select firstname , lastname, salary 
            From Employees
            where Title  Like '%Programmer' ;

8.	Select all columns for everyone whose last name contains   "O". 
    Query : Select * From Employees 
            where lastname Like '%o%';

9.	Select the lastname for everyone whose first name equals "Kelly". 
    Query : Select lastname FROM Employees 
            where firstname = 'Kelly'

10.	Select all columns for everyone whose last name ends in  "Moore". 
    Query : Select * From Employees 
            Where lastname Like '%Moore';

11.	Select all columns for everyone who are 35 and above.
    Query : Select * From Employees
            Where Age >= 35;

-- Using  multiple 'where'  clauses
12.	Select firstname ,lastname,age and salary of everyone whose age is above 24 and below 43.
    Query : Select firstname,lastname,age , salary From Employees 
            Where age Between 24 And 43 ; 
            (Or)
            Select firstname,lastname,age , salary From Employees 
            Where age > 24 And age < 43 ;

13.	Select firstname, title and lastname whose age is in the range 28  and 62 and salary greater than 31250.
    Query : Select firstname , title , lastname From  Employees
            where (age Between 27 and 63) and (Salary > 31250); // 

14.	Select all columns for everyone whose age is not more than 48 and salary not less than 21520.
    Query : Select * From Employees 
            Where Age <= 48 and salary >= 21520 ;

15.	Select firstname and age of everyone whose firstname starts with  "John"  and salary in the range 25000 and 35000.
    Query : Select FirstName,age From Employees 
            Where firstname Like 'John%' and salary Between 25000 and 35000;

-- Using 'Order By' clause
16.	Select all columns for everyone by their ages in descending order.
    Query : Select * From Employees 
            Order By age Desc;

17.	Select all columns for everyone by their ages in ascending order.
    Query : Select * From Employees 
            Order By age Asc;

18.	Select all columns for everyone by their salaries in descending order.  
    Query : Select * From Employees 
            Order By Salary Desc ;

19.	Select all columns for everyone by their salaries in ascending order.
    Query : Select * From Employees 
            Order By Salary ;

20.	Select all columns for everyone by their salaries in ascending order whose age not less than 17.
    Query : Select * From Employees
            Where Age >= 17
            Order By Salary ;

21.	Select all columns for everyone by their salaries in descending order whose age not more than 34.
    Query : Select * From Employees
            Where Age <= 34
            Order By Salary ;

-- Miscellaneous( count, sum(), max(), min())
22.	Select all columns for everyone by their length of firstname in ascending order.
    Query : Select * From Employees 
            Order By Len(firstname) Asc;

23.	Select the number of employees whose age is above 45.
    Query : Select Count(*) As num_of_employees From Employees 
            Where age > 45;

24.	Show the results by adding 5 to ages and removing 250 from salaries of all employees.
    Query : Select Age + 5 as age ,
		        Salary - 250 As salary
            From Employees ;

25.	Select the number of employees whose lastname ends with "re" or "ri" or "ks".
    Query : Select COUNT(*) as num_of_emp 
            From Employees 
            Where LastName Like '%re' or LastName Like '%ri' or LastName Like '%ks';

26.	Select the average salary of all your employees.
    Query : Select Avg(Salary) AS avg_salary From Employees;

27.	Select the average salary of Freshers.
    Query : Select Avg(salary) AS avg_fresher_salary 
            From Employees 
            Where Title = 'Fresher';

28.	Select the average age of Programmers.
    Query : Select Avg(Age) AS avg_programmer_age 
            From Employees
            Where Title = 'Programmer';

29.	Select the average salary of employees whose age is not less than 35 and not more than 50.
    Query : Select Avg(Salary) As avg_salary 
            From Employees 
            Where Age between 35 and 50 ;

30.	Select the number of Freshers.
    Query : Select Count(*) As num_freshers 
            From Employees
            Where Title = 'Fresher';

31.	What percentage of programmers constitute your employees.
    Query : Select Count(*) * 100 / (Select Count(*) From Employees) as percentage_programmers 
            From Employees
            Where Title = 'Programmer';

32.	What is the combined salary that you need to pay to the employees whose age is not less than 40.
    Query : Select Sum(Salary) As combined_salary 
            From Employees 
            where age >= 40; 

33.	What is the combined salary that you need to pay to all the Freshers and Programmers for 1 month.
    Query : Select Sum(Salary) as combined_salary_formonth
            From Employees
            Where Title in('Fresher','Programmer');

34.	What is the combined salary that you need to pay to all the Freshers whose age is greater than 27 for 3years.
    Query : Select Sum(Salary)*3 as freshers_threeyear_salary 
            From Employees
            Where Title = 'Fresher' and Age > 27;

-- Using Sub-Queries  ( and usage of 'in' and 'between')
35.	Select the eldest employees firstname, lastname and age whose salary is less than 35000.
    Query : Select FirstName , LastName , Age 
            From Employees 
            Where Age = (Select Max(Age) From Employees) And Salary < 35000;

36.	Who is the youngest General Manager.
    Query : Select * From Employees 
            Where Title = 'General Manager' 
                And Age = ( 
                        Select Min(Age) From Employees
                        Where Title = 'General Manager'
                    );

37.	Select the eldest fresher whose salary is less than 35000.
    Query : Select * From Employees
            Where Title = 'Fresher' And Salary < 35000 
                And Age = (Select Max(Age) From Employees
                        Where Title = 'Fresher'
                        );

38.	Select firstname and age of everyone whose firstname starts with  "John" or "Michael"  and salary in the range 17000 and 26000.
    Query : Select FirstName, Age
            From Employees
            Where FirstName Like 'John%'
                    Or FirstName Like 'Michael%'
                    And Salary Between 17000 And 26000;
 
-- Using 'Group By' and 'Having' clause
39.	How many employees are having each unique title. Select the title and display the number of employees present in ascending order.
    Query : Select Title , Count(*) num_employees  
            From Employees 
            Group By Title 
            Order by num_employees ;

40.	What is the average salary of each unique title of the employees. Select the title and display the average salary of employees in each.
    Query : Select  Title , AVG(Salary) as avg_salary 
            From Employees 
            Group By Title ; 

41.	What is the average salary of employees excluding Freshers.
    Query : Select Avg(Salary) as avg_salary
            From Employees 
            Where Title != 'Fresher';

42.	What is the average age of employees of each unique title.
    Query : Select Title , AVG(Age) as avg_age 
            From Employees 
            Group By Title;

43.	In the age range of  25 to 40 get the number of employees under each unique title.
    Query : Select Title , Count(*) num_employees 
            From Employees 
            Where Age Between 25 And 40
            Group By Title ;

44.	Show the average salary of each unique title of employees only if the average salary is not less than 25000.
    Query : Select AVG(Salary) As avg_salary , Title 
            From Employees 
            Group By Title 
            Having AVG(Salary) >= 25000 ;

45.	Show the sum of ages of each unique title of employee only if the sum of age is greater than 30.
    Query : Select SUM(Age) as total_age , Title
            From Employees
            Group By Title 
            Having SUM(Age) > 30;

-- Basic Data Modification
-- Using 'Update'
46.	Lisa Ray just got married to Michael Moore. She has requested that her last name be updated to Moore.
    Query : Update Employees 
            Set LastName = 'Moore'
            Where FirstName = 'Lisa';

47.	Ginger Fingers birthday is today, add 1 to his age and a bonus of 5000.
    Query : Update Employees 
            Set Age = Age + 1 , Salary = Salary + 5000
            Where FirstName = 'Ginger' and LastName = 'Finger';

48.	All 'Programmer's are now called "Engineer"s. Update all titles accordingly. 
    Query : Update Employees 
            Set Title = 'Engineer'
            Where Title = 'Programmer' ;

49.	Everyone whose making under 30000 are to receive a 3500 bonus. 
    Query : Update Employees 
            Set Salary = Salary + 3500 
            Where Salary < 30000;

50.	Everyone whose making over 35500 are to be deducted 15% of their salaries.
    Query : Update Employees 
            Set Salary = Salary - (Salary) * (15/100)
            Where Salary > 35500 ;


