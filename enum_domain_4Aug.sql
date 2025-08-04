select * from college

CREATE DOMAIN email_address_domain AS TEXT
    CHECK (VALUE ~ '^[a-zA-Z0-9.!#$%&''*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$')
    NOT NULL;


create table student (
id serial primary key,
name varchar,
mob varchar,
age int,
college_id int,
email email_address_domain
)

insert into student (name,mob,age,college_id,email) values ('stud1','123123',23,1,'stud@gmail')

create type  studeent_status as ENUM ('pass', 'fail', 'grace') 

alter table student add column status studeent_status

select * from student

update student set status = 'pass'

--------------------------------------------

create domain age_domain AS INTEGER
	check (VALUE >= 0 AND VALUE <= 120);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    email email_address_domain NOT NULL,
    age age_domain
);

INSERT INTO users (name, email, age) VALUES
('Alice Johnson', 'alice.johnson@example.com', 28),
('Bob Smith', 'bob.smith@gmail.com', 34),
('Charlie Adams', 'charlie.a123@yahoo.com', 45),
('Diana Lee', 'diana_lee@company.org', 52),
('Ethan Wright', 'ethan.wright@domain.net', 19);

SELECT * FROM USERS

CREATE TYPE user_role AS ENUM ('admin', 'editor', 'viewer'); 

ALTER TABLE users ADD COLUMN role user_role NOT NULL DEFAULT 'viewer';

select * from USERS

update users set role = 'editor'
