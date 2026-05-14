CREATE DATABASE StudentDB;
USE StudentDB;

-- 1. Bảng Khoa
CREATE TABLE Department (
    DeptID VARCHAR(5) PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- 2. Bảng SinhVien
CREATE TABLE Student (
    StudentID VARCHAR(6) PRIMARY KEY,
    FullName VARCHAR(50),
    Gender VARCHAR(10),
    BirthDate DATE,
    DeptID VARCHAR(5),
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

-- 3. Bảng MonHoc
CREATE TABLE Course (
    CourseID VARCHAR(6) PRIMARY KEY,
    CourseName VARCHAR(50),
    Credits INT
);

-- 4. Bảng DangKy
CREATE TABLE Enrollment (
    StudentID VARCHAR(6),
    CourseID VARCHAR(6),
    Score DECIMAL(4,2), 
    PRIMARY KEY (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

-- Chèn dữ liệu mẫu
INSERT INTO Department VALUES
('IT','Information Technology'),
('BA','Business Administration'),
('ACC','Accounting');

INSERT INTO Student VALUES
('S00001','Nguyen An','Male','2003-05-10','IT'),
('S00002','Tran Binh','Male','2003-06-15','IT'),
('S00003','Le Hoa','Female','2003-08-20','BA'),
('S00004','Pham Minh','Male','2002-12-12','ACC'),
('S00005','Vo Lan','Female','2003-03-01','IT'),
('S00006','Do Hung','Male','2002-11-11','BA'),
('S00007','Nguyen Mai','Female','2003-07-07','ACC'),
('S00008','Tran Phuc','Male','2003-09-09','IT');


insert into Enrollment(StudentID,CourseID,Score)
    values 
    ('S00001',1,78.7),
	('S00002',2,87.9),
	('S00003',3,95.6),
	('S00004',4,76.8),
	('S00005',5,68.8),
	('S00006',6,57.6),
	('S00007',7,94.5),
	('S00008',8,77.3);
    
insert into Course
values
(1,'Lap trinh Python', 340000),
(2,'Ngon ngu C', 300000),
(3,'Quan ly', 440000),
(4,'Ke toan', 370000),
(5,'Lap trinh Python', 340000),
(6,'Quan tri kinh doanh', 310000),
(7,'Ngan hang', 380000),
(8,'Ngon ngu C', 300000);


-- Câu 1: Tạo View ViewStudentBasic hiển thị: StudentID, FullName, và DeptName.
create view ViewStudentBasic as 
select StudentID,FullName,DeptName
from Student s
join Department d
on s.DeptID = d.DeptID;

-- Câu 2: Tạo một Regular Index tên là idxFullName cho cột FullName của bảng Student.

create index idxFullName on Student(FullName);

-- Câu 3: Viết Stored Procedure GetStudentsIT (không có tham số).
-- Chức năng: Hiển thị toàn bộ sinh viên thuộc khoa "Information Technology" 
-- trong bảng Student kết hợp với DeptName từ bảng Department.
-- Yêu cầu: Gọi procedure bằng lệnh CALL để kiểm tra.

delimiter //
create procedure GetStudentsIT() 
begin

	select s.StudentID,s.FullName,s.Gender,s.BirthDate, d.DeptID, d.DeptName from Student s
    join Department d
    on s.DeptID = d.DeptID
    having d.DeptID = 'IT';

end//

delimiter ; 

call GetStudentsIT();

-- Câu 4

-- a) Tạo View ViewStudentCountByDept hiển thị: DeptName, 
-- TotalStudents (số lượng sinh viên của mỗi khoa).

create view ViewStudentCountByDept as
select d.DeptName,count(StudentID) TotalStudents
from Department d
join Student s
on d.DeptID = s.DeptID
group by DeptName;

-- b) Từ View trên, viết truy vấn hiển thị khoa có nhiều sinh viên nhất.

create view ViewStudentCountByDepts as
select d.DeptName,count(StudentID) TotalStudents
from Department d
join Student s
on d.DeptID = s.DeptID
group by DeptName
order by TotalStudents desc
limit 1;


-- Câu 5
-- a) Viết Stored Procedure GetTopScoreStudent với tham số: IN varCourseID VARCHAR(6).
-- Chức năng: Hiển thị sinh viên có điểm cao nhất trong môn học được truyền vào.

delimiter //
create procedure GetTopScoreStudent (varCourseID varchar(6))
begin
	
    

    

end //

delimiter ;


 















