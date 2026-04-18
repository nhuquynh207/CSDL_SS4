create database miniProject_ss4;
use miniProject_ss4;

create table student (
	student_id int auto_increment primary key,
    student_name varchar(100) not null,
    student_email varchar(100) unique,
    student_date date not null
);

create table instractor (
	instractor_id int auto_increment primary key,
    ins_name varchar(100) not null,
    ins_email varchar(100) unique
);

create table course(
	cou_id int auto_increment primary key,
    cou_name varchar(100) not null unique,
    cou_description varchar(500) ,
    total_session int not null check(total_session >0 ),
    instractor_id int,
    foreign key (instractor_id) references instractor(instractor_id)
);


create table Enrollment(
	student_id int,
    cou_id int,
    enroll_date Date not null,
    foreign key (student_id) references student(student_id),
    foreign key (cou_id) references course(cou_id)
);

ALTER TABLE Enrollment
ADD CONSTRAINT unique_registration UNIQUE (student_id, cou_id);

create table Score (
	student_id int,
    cou_id int,
    score_middle int check(score_middle>=0 and score_middle <=10),
    score_last int check(score_last>=0 and score_last <=10),
    foreign key (student_id) references student(student_id),
    foreign key (cou_id) references course(cou_id)
    
);

-- Thêm dữ liệu bảng student
insert into student (student_name, student_email, student_date) 
values
('Nguyen Van A', 'vana@gmail.com', '2003-05-10'),
('Tran Thi B', 'thib@gmail.com', '2002-08-21'),
('Le Van C', 'vanc@gmail.com', '2004-01-15'),
('Pham Thi D', 'thid@gmail.com', '2003-11-30'),
('Hoang Van E', 'vane@gmail.com', '2002-03-25');

-- Thêm dữ liệu bảng instractor
insert into instractor (ins_name, ins_email) 
values
('Nguyen Van Teacher1', 'teacher1@gmail.com'),
('Tran Thi Teacher2', 'teacher2@gmail.com'),
('Le Van Teacher3', 'teacher3@gmail.com'),
('Pham Thi Teacher4', 'teacher4@gmail.com'),
('Hoang Van Teacher5', 'teacher5@gmail.com');

-- Thêm dữ liệu bảng course
insert into course (cou_name, cou_description, total_session, instractor_id) 
values
('Java Basic', 'Lap trinh Java co ban', 20, 1),
('Web Frontend', 'HTML CSS JS', 25, 2),
('Database MySQL', 'Quan ly co so du lieu', 15, 3),
('Python Basic', 'Nhap mon Python', 18, 4),
('Data Structure', 'Cau truc du lieu', 22, 5);

insert into Enrollment (student_id, cou_id, enroll_date) values
(1, 1, '2024-01-10'),
(1, 2, '2024-01-12'),
(2, 1, '2024-01-15'),
(2, 3, '2024-01-18'),
(3, 2, '2024-01-20'),
(3, 4, '2024-01-22'),
(4, 3, '2024-01-25');


insert into Score (student_id, cou_id, score_middle, score_last) values
(1, 1, 7, 8),
(1, 2, 6, 7),
(2, 1, 8, 9),
(2, 3, 5, 6),
(3, 2, 9, 9),
(3, 4, 7, 8),
(4, 3, 6, 7);

update student
set student_email = 'abc@gmail.com'
where student_id=2;

update course
set cou_description = 'Môn học mới đang được cập nhật'
where cou_id = 1;

update Score
set score_last = 10
where student_id = 4 and cou_id = 3;

delete from Enrollment
where student_id = 1 and cou_id = 2;

delete from Score
where student_id = 1 and cou_id = 2;
select * from student;

select * from instractor;

select * from course;

select * from Enrollment;

select * from Score;

