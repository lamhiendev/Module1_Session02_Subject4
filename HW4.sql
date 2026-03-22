CREATE database ElearningDB;

CREATE SCHEMA elearning;

SET search_path to elearning;

CREATE TABLE Students(
	student_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	email varchar unique not null
);

CREATE TABLE Instructors(
	instructor_id serial primary key,
	first_name varchar(50) not null,
	last_name varchar(50) not null,
	email varchar unique not null
);

CREATE TABLE Courses(
	course_id serial primary key,
	course_name varchar(100) not null,
	instructor_id serial references Instructors(instructor_id)
);

CREATE TABLE Enrollments(
	enrollment_id serial primary key,
	student_id serial references Students(student_id),
	course_id serial references Courses(course_id),
	enroll_date date not null
);

CREATE TABLE Assignments(
	assignment_id serial primary key,
	course_id serial references Courses(course_id),
	tilte varchar(100) not null,
	due_date date not null
);

CREATE TABLE Submissions(
	submission_id serial primary key,
	assignment_id serial references Assignments(assignment_id),
	student_id serial references Students(student_id),
	submission_date date not null,
	grade numeric(3,2)
);