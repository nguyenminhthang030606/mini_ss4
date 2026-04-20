create database OnlineLearning;
use OnlineLearning;
 
 -- bảng sinh viên
create table Student (
	student_id int primary key auto_increment,
    full_name varchar(100) not null,
    birthday date,
    email varchar(100) unique not null
 );
 
 -- bảng giảng viên
 create table Instructor (
	instructor_id int primary key auto_increment,
    full_name varchar(100) not null, 
    email varchar(100) unique not null
 );
 
 -- bảng khóa học
 create table Course (
	course_id int primary key auto_increment,
    course_name varchar(200) not null,
    description text, -- mô tả 
    lessons int check (lessons > 0),
    instructor_id int,
    foreign key (instructor_id) references Instructor(instructor_id)
 );
 
 -- bảng đăng ký 
 create table Enrollment (
	enrollment_id int primary key auto_increment,
    student_id int,
    course_id int,
    enroll_date date default(current_date),
    unique (student_id, course_id), -- k trùng
    foreign key (student_id) references Student(student_id),
    foreign key (course_id) references Course(course_id)
 );
 
 -- bảng kết quả 
 create table Score (
	student_id int,
    course_id int,
    midterm_score decimal(4, 2) check (midterm_score > 0 and midterm_score < 10),
	final_score decimal(4, 2) check (final_score > 0 and final_score < 10),
    primary key (student_id, course_id),
    foreign key (student_id) references Student(student_id),
    foreign key (course_id) references Course(course_id)
 );
 
 -- thêm sinh viên
 insert into Student (full_name, birthday, email) values
('Nguyen Huu Nam', '2005-01-01', 'nam@gmail.com'),
('Tran Thi Mai', '2005-02-02', 'mai@gmail.com'),
('Le Van Tung', '2004-10-10', 'tung@gmail.com'),
('Pham Minh An', '2005-12-12', 'an@gmail.com'),
('Hoang Anh Tuan', '2005-05-05', 'tuan@gmail.com');
 
 -- thêm giảng viên
 insert into Instructor (full_name, email) values
 ('Thay Ba SQL', 'ba.sql@edu.vn'),
('Co Lien Python', 'lien.py@edu.vn'),
('Thay Duc Web', 'duc.web@edu.vn'),
('Co Hanh AI', 'hanh.ai@edu.vn'),
('Thay Tung Java', 'tung.java@edu.vn');

-- thêm khóa học
insert into Course (course_name, description, lessons, instructor_id) values 
('SQL Basic', 'Học về database', 10, 1),
('Python Pro', 'Lập trình dữ liệu', 15, 2),
('Web Design', 'HTML/CSS/JS', 12, 3),
('AI Intro', 'Trí tuệ nhân tạo', 20, 4),
('Java Core', 'Lập trình hướng đối tượng', 18, 5);
 
 -- đăng ký học
insert into Enrollment (student_id, course_id) values 
(1, 1), (2, 1), (3, 2), (4, 3), (5, 4);

-- nhập điểm
insert into Score values 
(1, 1, 8.5, 9.0), (2, 1, 7.0, 6.5), (3, 2, 9.0, 8.5);

-- cập nhật
update Student set email = 'nam.pro@gmail.com' where student_id = 1;
update Course set description = 'Học sâu về SQL và tối ưu' where course_id = 1;
update Score set final_score = 10 where student_id = 1 and course_id = 1;


select * from Student;
select * from  Instructor;
select * from  Course;
select * from Enrollment;
select * from  Score;
 