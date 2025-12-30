create database kiemtra;
use kiemtra;
create table students (
	student_id char(10) primary key,
    student_name varchar(50) not null,
    email varchar(50) not null unique,
    phone char(10) not null unique
);
create table courses (
	course_id int primary key,
    course_name varchar(200) not null,
    credit int not null check (credit > 0) 
);

create table enrollment (
	primary key (student_id, course_id),
	student_id char(10),
    foreign key (student_id) references students(student_id),
    course_id int,
    foreign key (course_id) references courses(course_id),
    grade decimal(4,2) not null check (grade between 0 and 10) default 0
);

insert into students 
values ('SV1','Nguyen Van A', 'nguyenvana@gmail.com', '0999999999'),
('SV2','Nguyen Van B', 'nguyenvanb@gmail.com','0123456789'),
('SV3','Nguyen Van C','nguyenvanc@gmail.com','0198765432'),
('SV4','Nguyen Van D', 'nguyenvand@gmail.com','0876584133'),
('SV5','Nguyen Van E', 'nguyenvane@gmail.com','0888888888');

insert into courses 
values (1, 'Lap trinh C', 3),
(2, 'Lap trinh C++', 2),
(3, 'Lap trinh huong doi tuong', 4),
(4, 'Lap trinh frontend voi React', 2),
(5, 'Cau truc du lieu va giai thuat', 3);

insert into enrollment (student_id, course_id, grade)
 values 
 ('SV1', 1,8),
 ('SV3', 2,7),
 ('SV2', 3,6),
 ('SV2', 4,5),
 ('SV3', 5,4);
 
 update enrollment
 set grade = 9
 where student_id = 'SV2' and course_id = 3;
 
select student_name, email, phone from students;

delete from courses
where course_id = 101;

-- 07:25:57	delete from courses where course_id = 101	0 row(s) affected	0.000 sec
-- he thong cua em khong bao loi nhung cung khong xoa dong nao vi :
-- cu phap cau lenh dung
-- khi dieu kien trong where khong khop voi ban ghi nao thi mysql van thuc thi binh thuong nhung se tra ve ket qua 0 row affected la khong co ban ghi nao bi anh huong
