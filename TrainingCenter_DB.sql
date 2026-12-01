-- ==========================================================
-- 1. انشاء قاعدة البيانات والجداول
-- ==========================================================

create table Departments (
    DepartmentID int constraint pk_Departments_DepartmentID primary key,
    DepartmentName nvarchar(50) not null constraint un_Departments_DepartmentName unique
);

create table Employees (
    EmployeeID int constraint pk_Employees_EmployeeID primary key,
    FirstName nvarchar(50) not null,
    LastName nvarchar(50) not null,
    DepartmentID int constraint fk_Employees_DepartmentID foreign key references Departments(DepartmentID),
    Salary decimal(10,2) constraint ck_Employees_Salary check (Salary >= 0)
);

create table LeaveRequests (
    LeaveID int constraint pk_LeaveRequests_LeaveID primary key,
    EmployeeID int constraint fk_LeaveRequests_EmployeeID foreign key references Employees(EmployeeID),
    StartDate date not null,
    EndDate date not null,
    Reason nvarchar(100),
    Status nvarchar(20) constraint ck_LeaveRequests_Status check (Status in ('Pending', 'Approved', 'Rejected'))
);

create table Instructors (
    InstructorID int constraint pk_Instructors_InstructorID primary key,
    FirstName nvarchar(50) not null,
    LastName nvarchar(50) not null
);

create table TrainingCourses (
    CourseID int constraint pk_TrainingCourses_CourseID primary key,
    CourseName nvarchar(100) not null,
    StartDate date not null,
    EndDate date not null,
    InstructorID int constraint fk_TrainingCourses_InstructorID foreign key references Instructors(InstructorID)
);

-- ==========================================================
-- 2. اضافة البيانات
-- ==========================================================

insert into Departments (DepartmentID, DepartmentName)
values
(1, 'HR'),
(2, 'Finance'),
(3, 'IT'),
(4, 'Marketing'),
(5, 'Operations'),
(6, 'Sales'),
(7, 'Customer Service'),
(8, 'Research and Development');

insert into Employees
values
(1, 'John', 'Doe', 1, 50000.00),
(2, 'Jane', 'Smith', 2, 60000.00),
(3, 'Ahmad', 'Ali', 3, 55000.00),
(4, 'Sara', 'Khan', 2, 52000.00),
(5, 'Mohamed', 'Hassan', 1, 48000.00),
(6, 'Hassan', 'Ali', 1, 54000.00),
(7, 'Fatima', 'Khaled', 2, 62000.00),
(8, 'Amr', 'Mohamed', 3, 56000.00),
(9, 'Sara', 'Ahmed', 4, 51000.00),
(10, 'Ahmed', 'Youssef', 1, 59000.00);

insert into Instructors
values
(1, 'Sarah', 'Johnson'),
(2, 'James', 'Smith'),
(3, 'Mary', 'Davis'),
(4, 'Ahmed', 'Hassan'),
(5, 'Fatima', 'Ali'),
(6, 'Yasmine', 'Ali'),
(7, 'Mohamed', 'Hassan'),
(8, 'Ahmed', 'Youssef'),
(9, 'Amr', 'Mohamed'),
(10, 'Sara', 'Ahmed');

insert into TrainingCourses
values
(201, 'Leadership Skills', '2023-11-05', '2023-11-07', 1),
(202, 'Excel Advanced', '2023-11-12', '2023-11-14', 2),
(203, 'Time Management', '2023-11-20', '2023-11-21', 3),
(204, 'Communication Tips', '2023-12-02', '2023-12-04', 4),
(205, 'Conflict Resolution', '2023-12-10', '2023-12-11', 5),
(206, 'Negotiation Skills', '2023-12-20', '2023-12-22', 6),
(207, 'Financial Planning', '2024-01-05', '2024-01-07', 7),
(208, 'Leadership Workshop', '2024-01-10', '2024-01-12', 8),
(209, 'Effective Communication', '2024-01-15', '2024-01-17', 9),
(210, 'Time Management', '2024-01-20', '2024-01-22', 10);

insert into LeaveRequests
values
(101, 1, '2023-10-10', '2023-10-14', 'Annual Leave', 'Approved'),
(102, 3, '2023-11-05', '2023-11-07', 'Conference', 'Pending'),
(103, 2, '2023-10-20', '2023-10-21', 'Sick Leave', 'Approved'),
(104, 4, '2023-12-01', '2023-12-03', 'Family Emergency', 'Pending'),
(105, 5, '2023-10-25', '2023-10-26', 'Personal', 'Approved');

-- ==========================================================
-- 3. طلبات التعديل والحذف
-- ==========================================================

-- 1. تحديث راتب الموظف بالرقم 5 ليكون 52000.00
update Employees
set Salary = 52000.00
where EmployeeID = 5;

-- 2. تغيير اسم القسم رقم 1
update Departments
set DepartmentName = 'Human Resources'
where DepartmentID = 1;

-- 3. تحديث تاريخ بداية الدورة التدريبية رقم 202 ليكون 2023-11-13
update TrainingCourses
set StartDate = '2023-11-13'
where CourseID = 202;

-- 4. حذف الموظف بالرقم 8
delete Employees
where EmployeeID = 8;

-- 5. حذف القسم رقم 7
delete Departments
where DepartmentID = 7;

-- 6. حذف الدورة التدريبية رقم 205
delete TrainingCourses
where CourseID = 205;

-- ==========================================================
-- 4. استعلامات بسيطة
-- ==========================================================

-- 1. الحصول على اسماء ورواتب الموظفين
select FirstName + ' ' + LastName as name, Salary
from Employees;

-- 2. حساب متوسط الرواتب
select avg(Salary) as average_salary
from Employees;

-- 3. استرجاع اسماء الاقسام
select DepartmentName
from Departments;

-- 4. استرجاع اسماء وتواريخ بداية الدورات التدريبية
select CourseName, StartDate
from TrainingCourses;

-- ==========================================================
-- 5. استعلامات معقدة
-- ==========================================================

-- 1. عدد الموظفين في كل قسم مع متوسط رواتبهم
select DepartmentName, count(*) as number_of_employees, avg(Salary) as average_of_salary
from Employees as e, Departments as d
where e.DepartmentID = d.DepartmentID
group by DepartmentName;

-- 2. اسماء المدربين واسماء الدورات التي يقدمونها
select FirstName + ' ' + LastName as name, CourseName
from Instructors as i, TrainingCourses as t
where i.InstructorID = t.InstructorID;

-- 3. اسماء الموظفين والاقسام التي يعملون فيها مع حساب متوسط رواتب كل قسم
select e.FirstName + ' ' + e.LastName as name, d.DepartmentName,
       (select avg(Salary) from Employees where DepartmentID = e.DepartmentID) as average_department_salary
from Employees as e, Departments as d
where e.DepartmentID = d.DepartmentID;

-- 4. عدد الاجازات المعتمدة والمرفوضة لكل موظف
select e.FirstName + ' ' + e.LastName as name,
       count(case when l.Status = 'Approved' then 1 end) as approved_leaves,
       count(case when l.Status = 'Rejected' then 1 end) as rejected_leaves
from Employees as e
left join LeaveRequests as l on e.EmployeeID = l.EmployeeID
group by e.EmployeeID, e.FirstName, e.LastName;

-- 5. استرجاع عدد الموظفين في كل قسم
select count(*) as num_of_emp, DepartmentName
from Departments as d, Employees as e
where d.DepartmentID = e.DepartmentID
group by DepartmentName;

-- 6. استرجاع اسم المدرب وعدد الدورات التدريبية التي يقوم بتدريبها
select FirstName + ' ' + LastName as name, count(*) as num_of_courses
from Instructors as i, TrainingCourses as t
where i.InstructorID = t.InstructorID
group by FirstName, LastName;

-- 7. استرجاع اسماء الموظفين واسماء الاقسام التي يعملون فيها
select FirstName + ' ' + LastName as name, DepartmentName
from Employees as e, Departments as d
where e.DepartmentID = d.DepartmentID;

-- 8. استرجاع اسماء الموظفين الذين يعملون في الاقسام التي لديها اكثر من 3 موظفين
select FirstName + ' ' + LastName as name, DepartmentName
from Employees as e, Departments as d
where e.DepartmentID = d.DepartmentID
and e.DepartmentID in (
    select DepartmentID
    from Employees
    group by DepartmentID
    having count(*) > 3
);

-- 9. استرجاع اسماء الموظفين مرتبة حسب اسم القسم الذي يعملون فيه
select FirstName, LastName, DepartmentName
from Employees as e, Departments as d
where e.DepartmentID = d.DepartmentID
order by DepartmentName;

-- 10. استرجاع الدورات التدريبية التي يقوم بتدريبها المدرب Sarah Johnson
select CourseName, FirstName + ' ' + LastName as name, i.InstructorID
from TrainingCourses as t, Instructors as i
where t.InstructorID = i.InstructorID
and FirstName = 'Sarah'
and LastName = 'Johnson';

-- 11. استرجاع اسماء القسم ومجموع الرواتب للموظفين في كل قسم
select DepartmentName, sum(Salary) as sum_of_salaries
from Employees as e, Departments as d
where e.DepartmentID = d.DepartmentID
group by DepartmentName;

-- 12. استرجاع اسم القسم والموظف الذي يتقاضى اعلى راتب في كل قسم
select d.DepartmentName, e.FirstName + ' ' + e.LastName as name, e.Salary as max_salary
from Employees as e, Departments as d
where e.DepartmentID = d.DepartmentID
and e.Salary = (
    select max(Salary)
    from Employees
    where DepartmentID = e.DepartmentID
);

-- 13. استرجاع عدد الدورات التدريبية التي تبدأ بعد تاريخ 2023-12-01
select count(*) as courses_after_dec_2023
from TrainingCourses
where StartDate > '2023-12-01';
