create database test_dp;
use test_dp;
create table student
(
S_ID int,
Name varchar(50),
City varchar(50)
);

insert into student(S_ID, Name, City)
values(1001,'Nimal','Kandy'),
(1002,'Ayesha','Colombo'),
(1003,'Kavin','Jaffna');

create table movie
(
M_ID int,
Name varchar(50),
Director varchar(50)
);

drop TABLE movie;

insert into Movie
values(1,'lik','Aathif'),
(2,'Leo','Saros'),
(3,'With Love','Saath'),
(4,'Hi','Saheer'),
(5,'Hi Nana','Hamthan');
Select * from movie;