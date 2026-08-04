use bbd;
select * from training;
alter table training add column fees int;
alter table training add column city varchar(20),add column state varchar(20);
update training set fees=6000 where s_id=101;
update training set city='lucknow' where s_id=101;
update training set state='up' where s_id=101;
insert into training values(102,'alok','dsda','alok@gmail.com',6000,'lucknow','up');
insert into training values(103,'anshu','java','anshu@gmail.com',6000,'lucknow','up');
insert into training values(104,'ahaan','oops','ahaan@gmail.com',6000,'lucknow','up');
insert into training values(105,'shivam','python','shivam@gmail.com',6000,'lucknow','up');
insert into training values(106,'krish','law','krish@gmail.com',6000,'lucknow','up');

alter table training modify fees bigint;
alter table training rename training_info;
