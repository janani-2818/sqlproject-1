use event_management;

#1 usertable
create table users(
user_id int primary key ,
name varchar(50),
email varchar(50) unique,
role varchar(20));

select*from users;

#inserting usertable values

insert into users (user_id,name,email,role) values
(1,'Arun','arun1@gmail.com','admin'),
(2,'Meena','meena2@gmail.com','organizer'),
(3,'Ravi','ravi3@gmail.com','organizer'),
(4,'Divya','divya4@gmail.com','admin'),
(5,'Karthik','karthik5@gmail.com','organizer'),
(6,'Suresh','suresh6@gmail.com','organizer'),
(7,'Priya','priya7@gmail.com','admin'),
(8,'Vignesh','vignesh8@gmail.com','organizer'),
(9,'Nisha','nisha9@gmail.com','organizer'),
(10,'Rahul','rahul10@gmail.com','admin'),
(11,'Anitha','anitha11@gmail.com','organizer'),
(12,'Bala','bala12@gmail.com','organizer'),
(13,'Charan','charan13@gmail.com','admin'),
(14,'Dinesh','dinesh14@gmail.com','organizer'),
(15,'Esha','esha15@gmail.com','organizer'),
(16,'Farhan','farhan16@gmail.com','admin'),
(17,'Gokul','gokul17@gmail.com','organizer'),
(18,'Harini','harini18@gmail.com','organizer'),
(19,'Irfan','irfan19@gmail.com','admin'),
(20,'Janani','janani20@gmail.com','organizer'),
(21,'Kiran','kiran21@gmail.com','organizer'),
(22,'Lavanya','lavanya22@gmail.com','admin'),
(23,'Manoj','manoj23@gmail.com','organizer'),
(24,'Nandhini','nandhini24@gmail.com','organizer'),
(25,'Omprakash','om25@gmail.com','admin'),
(26,'Pavithra','pavi26@gmail.com','organizer'),
(27,'Qureshi','qureshi27@gmail.com','organizer'),
(28,'Ramesh','ramesh28@gmail.com','admin'),
(29,'Saranya','saranya29@gmail.com','organizer'),
(30,'Tamil','tamil30@gmail.com','organizer'),
(31,'Uday','uday31@gmail.com','admin'),
(32,'Varsha','varsha32@gmail.com','organizer'),
(33,'Wasim','wasim33@gmail.com','organizer'),
(34,'Xavier','xavier34@gmail.com','admin'),
(35,'Yamini','yamini35@gmail.com','organizer'),
(36,'Zahir','zahir36@gmail.com','organizer'),
(37,'Ajith','ajith37@gmail.com','admin'),
(38,'Bhavya','bhavya38@gmail.com','organizer'),
(39,'Celine','celine39@gmail.com','organizer'),
(40,'Dev','dev40@gmail.com','admin'),
(41,'Elango','elango41@gmail.com','organizer'),
(42,'Fathima','fathima42@gmail.com','organizer'),
(43,'Ganesh','ganesh43@gmail.com','admin'),
(44,'Hema','hema44@gmail.com','organizer'),
(45,'Indhu','indhu45@gmail.com','organizer'),
(46,'Jagan','jagan46@gmail.com','admin'),
(47,'Keerthi','keerthi47@gmail.com','organizer'),
(48,'Logesh','logesh48@gmail.com','organizer'),
(49,'Muthu','muthu49@gmail.com','admin'),
(50,'Naveen','naveen50@gmail.com','organizer');
select*from users;
-----------------------------------------------------------------------------------------------------------------------------------------------------
#2 admin table
create table admin(
admin_id int primary key auto_increment,
user_id int,
foreign key (user_id) references users(user_id));

#2 inserting values in admin table
INSERT INTO admin (user_id) VALUES
(1),(4),(7),(10),(13),
(16),(19),(22),(25),(28),
(31),(34),(37),(40),(43),
(46),(49);
select*from admin; 



---------------------------------------------------------------------------------------------------------------------------------------------------
#3 organizers
create table organizers(
organizer_id int primary key auto_increment,
user_id int,
experience int,
foreign key (user_id) references users (user_id));
# inserting oraganizers 
INSERT INTO organizers (user_id,experience) VALUES
(2,3),(3,5),(5,2),(6,4),(8,6),
(9,3),(11,7),(12,2),(14,5),(15,4),
(17,6),(18,3),(20,5),(21,2),(23,4),
(24,6),(26,3),(27,5),(29,2),(30,4),
(32,7),(33,3),(35,5),(36,2),(38,4),
(39,6),(41,3),(42,5),(44,2),(45,4),
(47,6),(48,3),(50,5);

select*from organizers;
--------------------------------------------------------------------------------------------------------------------------------------------------------
#4 venues 
create table venues(
venue_id int primary key auto_increment,
venue_name varchar(50),
location varchar(50));

# inserting venues
insert into venues (venue_name,location) values
('Grand Hall','Chennai'),
('City Center','Coimbatore'),
('Royal Palace','Madurai'),
('Expo Arena','Trichy'),
('Sky Lounge','Salem'),
('Ocean View','Pondicherry'),
('Green Park','Erode'),
('Sunshine Auditorium','Vellore'),
('Metro Convention Center','Tirunelveli'),
('Silver Oak Hall','Thanjavur');
select*from venues;

---------------------------------------------------------------------------------------------------------------------------------------------------------
#5 events 
create table events(
event_id int primary key auto_increment,
event_name varchar(50),
event_date date,
capacity int check(capacity<=50),
venue_id int,
foreign key(venue_id) references venues(venue_id));


#inserting events values


insert into events (event_name,event_date,capacity,venue_id) values
('Tech Summit','2026-04-10',50,1),
('Music Fest','2026-05-12',40,2),
('Startup Meet','2026-06-15',45,3),
('AI Conference','2026-07-20',50,4),
('Cultural Night','2026-08-10',35,5),
('Business Expo','2026-09-05',30,6),
('Coding Workshop','2026-10-11',25,7),
('Dance Competition','2026-11-18',50,8),
('Marketing Seminar','2026-12-03',20,9),
('Robotics Challenge','2027-01-15',50,10);

select*from events;
----------------------------------------------------------------------------------------------------------------------------------------------------------
#6 participants
create table participants(
participant_id int primary key auto_increment,
name varchar(50),
email varchar(50));

#inserting participants values

insert into participants (name,email) values
('Aarav','aarav1@gmail.com'),
('Diya','diya2@gmail.com'),
('Kavin','kavin3@gmail.com'),
('Ishita','ishita4@gmail.com'),
('Rohan','rohan5@gmail.com'),
('Ananya','ananya6@gmail.com'),
('Vikram','vikram7@gmail.com'),
('Meera','meera8@gmail.com'),
('Arjun','arjun9@gmail.com'),
('Pooja','pooja10@gmail.com'),
('Surya','surya11@gmail.com'),
('Nithya','nithya12@gmail.com'),
('Aditya','aditya13@gmail.com'),
('Sneha','sneha14@gmail.com'),
('Rahul','rahul15@gmail.com'),
('Keerthana','keerthana16@gmail.com'),
('Manish','manish17@gmail.com'),
('Divya','divya18@gmail.com'),
('Karthi','karthi19@gmail.com'),
('Lavanya','lavanya20@gmail.com'),
('Sanjay','sanjay21@gmail.com'),
('Harsha','harsha22@gmail.com'),
('Pradeep','pradeep23@gmail.com'),
('Swathi','swathi24@gmail.com'),
('Girish','girish25@gmail.com'),
('Deepa','deepa26@gmail.com'),
('Yash','yash27@gmail.com'),
('Monika','monika28@gmail.com'),
('Naveen','naveen29@gmail.com'),
('Bhavana','bhavana30@gmail.com'),
('Ajay','ajay31@gmail.com'),
('Ritika','ritika32@gmail.com'),
('Vimal','vimal33@gmail.com'),
('Sowmya','sowmya34@gmail.com'),
('Tarun','tarun35@gmail.com'),
('Aishwarya','aishwarya36@gmail.com'),
('Kishore','kishore37@gmail.com'),
('Janani','janani38@gmail.com'),
('Ramesh','ramesh39@gmail.com'),
('Shalini','shalini40@gmail.com'),
('Varun','varun41@gmail.com'),
('Preethi','preethi42@gmail.com'),
('Aravind','aravind43@gmail.com'),
('Nandha','nandha44@gmail.com'),
('Tejas','tejas45@gmail.com'),
('Ila','ila46@gmail.com'),
('Dharun','dharun47@gmail.com'),
('Madhavi','madhavi48@gmail.com'),
('Lokesh','lokesh49@gmail.com'),
('Pavithra','pavithra50@gmail.com');

select*from participants;
--------------------------------------------------------------------------------------------------------------------------------------------------------
#7 registrations
create table registrations(
participation_id int,
event_id int,
registration_date date);

#inserting registrations
INSERT INTO registrations (participation_id,event_id,registration_date) VALUES
(1,1,'2026-03-01'),
(2,1,'2026-03-01'),
(3,2,'2026-03-01'),
(4,2,'2026-03-02'),
(5,3,'2026-03-02'),
(6,3,'2026-03-02'),
(7,4,'2026-03-03'),
(8,4,'2026-03-03'),
(9,5,'2026-03-03'),
(10,5,'2026-03-04'),
(11,6,'2026-03-04'),
(12,6,'2026-03-04'),
(13,7,'2026-03-05'),
(14,7,'2026-03-05'),
(15,8,'2026-03-05'),
(16,8,'2026-03-06'),
(17,9,'2026-03-06'),
(18,9,'2026-03-06'),
(19,10,'2026-03-07'),
(20,10,'2026-03-07'),
(21,1,'2026-03-08'),
(22,2,'2026-03-08'),
(23,3,'2026-03-08'),
(24,4,'2026-03-09'),
(25,5,'2026-03-09'),
(26,6,'2026-03-09'),
(27,7,'2026-03-10'),
(28,8,'2026-03-10'),
(29,9,'2026-03-10'),
(30,10,'2026-03-11'),
(31,1,'2026-03-11'),
(32,2,'2026-03-11'),
(33,3,'2026-03-12'),
(34,4,'2026-03-12'),
(35,5,'2026-03-12'),
(36,6,'2026-03-13'),
(37,7,'2026-03-13'),
(38,8,'2026-03-13'),
(39,9,'2026-03-14'),
(40,10,'2026-03-14'),
(41,1,'2026-03-14'),
(42,2,'2026-03-15'),
(43,3,'2026-03-15'),
(44,4,'2026-03-15'),
(45,5,'2026-03-16'),
(46,6,'2026-03-16'),
(47,7,'2026-03-16'),
(48,8,'2026-03-17'),
(49,9,'2026-03-17'),
(50,10,'2026-03-17'),
(1,2,'2026-03-18'),
(2,3,'2026-03-18'),
(3,4,'2026-03-18'),
(4,5,'2026-03-19'),
(5,6,'2026-03-19'),
(6,7,'2026-03-19'),
(7,8,'2026-03-20'),
(8,9,'2026-03-20'),
(9,10,'2026-03-20'),
(10,1,'2026-03-21');
select*from registrations;

----------------------------------------------------------------------------------------------------------------------------------------------------------
#8 payments table
create table payments(
payment_id int,
registration_id int,
amount decimal(10,2),
payment_method varchar(20),
status varchar(20));

#inserting payments values
insert into payments (registration_id,amount,payment_method,status) values
(1,500.00,'UPI','Paid'),
(2,500.00,'Card','Paid'),
(3,600.00,'Cash','Paid'),
(4,450.00,'UPI','Unpaid'),
(5,500.00,'Card','Paid'),
(6,700.00,'UPI','Paid'),
(7,500.00,'Cash','Unpaid'),
(8,650.00,'Card','Paid'),
(9,500.00,'UPI','Paid'),
(10,550.00,'Card','Unpaid'),

(11,600.00,'Cash','Paid'),
(12,500.00,'UPI','Paid'),
(13,450.00,'Card','Unpaid'),
(14,700.00,'Cash','Paid'),
(15,500.00,'UPI','Paid'),
(16,650.00,'Card','Unpaid'),
(17,500.00,'Cash','Paid'),
(18,600.00,'UPI','Paid'),
(19,550.00,'Card','Unpaid'),
(20,500.00,'Cash','Paid'),

(21,700.00,'UPI','Paid'),
(22,500.00,'Card','Unpaid'),
(23,600.00,'Cash','Paid'),
(24,450.00,'UPI','Paid'),
(25,500.00,'Card','Unpaid'),
(26,650.00,'Cash','Paid'),
(27,500.00,'UPI','Paid'),
(28,600.00,'Card','Unpaid'),
(29,550.00,'Cash','Paid'),
(30,500.00,'UPI','Paid'),

(31,700.00,'Card','Unpaid'),
(32,500.00,'Cash','Paid'),
(33,600.00,'UPI','Paid'),
(34,450.00,'Card','Unpaid'),
(35,500.00,'Cash','Paid'),
(36,650.00,'UPI','Paid'),
(37,500.00,'Card','Unpaid'),
(38,600.00,'Cash','Paid'),
(39,550.00,'UPI','Paid'),
(40,500.00,'Card','Unpaid'),

(41,700.00,'Cash','Paid'),
(42,500.00,'UPI','Paid'),
(43,600.00,'Card','Unpaid'),
(44,450.00,'Cash','Paid'),
(45,500.00,'UPI','Paid'),
(46,650.00,'Card','Unpaid'),
(47,500.00,'Cash','Paid'),
(48,600.00,'UPI','Paid'),
(49,550.00,'Card','Unpaid'),
(50,500.00,'Cash','Paid'),

(51,700.00,'UPI','Paid'),
(52,500.00,'Card','Unpaid'),
(53,600.00,'Cash','Paid'),
(54,450.00,'UPI','Paid'),
(55,500.00,'Card','Unpaid'),
(56,650.00,'Cash','Paid'),
(57,500.00,'UPI','Paid'),
(58,600.00,'Card','Unpaid'),
(59,550.00,'Cash','Paid'),
(60,500.00,'UPI','Paid');


---------------------------------------------------------------------------------------------------------------------------------------------------
#9 categories

INSERT INTO payments (registration_id,amount,payment_method,status) VALUES
(1,500.00,'UPI','Paid'),
(2,500.00,'Card','Paid'),
(3,600.00,'Cash','Paid'),
(4,450.00,'UPI','Unpaid'),
(5,500.00,'Card','Paid'),
(6,700.00,'UPI','Paid'),
(7,500.00,'Cash','Unpaid'),
(8,650.00,'Card','Paid'),
(9,500.00,'UPI','Paid'),
(10,550.00,'Card','Unpaid'),

(11,600.00,'Cash','Paid'),
(12,500.00,'UPI','Paid'),
(13,450.00,'Card','Unpaid'),
(14,700.00,'Cash','Paid'),
(15,500.00,'UPI','Paid'),
(16,650.00,'Card','Unpaid'),
(17,500.00,'Cash','Paid'),
(18,600.00,'UPI','Paid'),
(19,550.00,'Card','Unpaid'),
(20,500.00,'Cash','Paid'),

(21,700.00,'UPI','Paid'),
(22,500.00,'Card','Unpaid'),
(23,600.00,'Cash','Paid'),
(24,450.00,'UPI','Paid'),
(25,500.00,'Card','Unpaid'),
(26,650.00,'Cash','Paid'),
(27,500.00,'UPI','Paid'),
(28,600.00,'Card','Unpaid'),
(29,550.00,'Cash','Paid'),
(30,500.00,'UPI','Paid'),

(31,700.00,'Card','Unpaid'),
(32,500.00,'Cash','Paid'),
(33,600.00,'UPI','Paid'),
(34,450.00,'Card','Unpaid'),
(35,500.00,'Cash','Paid'),
(36,650.00,'UPI','Paid'),
(37,500.00,'Card','Unpaid'),
(38,600.00,'Cash','Paid'),
(39,550.00,'UPI','Paid'),
(40,500.00,'Card','Unpaid'),

(41,700.00,'Cash','Paid'),
(42,500.00,'UPI','Paid'),
(43,600.00,'Card','Unpaid'),
(44,450.00,'Cash','Paid'),
(45,500.00,'UPI','Paid'),
(46,650.00,'Card','Unpaid'),
(47,500.00,'Cash','Paid'),
(48,600.00,'UPI','Paid'),
(49,550.00,'Card','Unpaid'),
(50,500.00,'Cash','Paid'),

(51,700.00,'UPI','Paid'),
(52,500.00,'Card','Unpaid'),
(53,600.00,'Cash','Paid'),
(54,450.00,'UPI','Paid'),
(55,500.00,'Card','Unpaid'),
(56,650.00,'Cash','Paid'),
(57,500.00,'UPI','Paid'),
(58,600.00,'Card','Unpaid'),
(59,550.00,'Cash','Paid'),
(60,500.00,'UPI','Paid');
select*from payments;


--------------------------------------------------------------------------------------------------------------------------------------------------
#10 event_category

create table event_category(
event_id int,
category_id int);

#inserting categories values
insert into event_category (event_id,category_id) values
(1,1),
(1,2),
(2,2),
(2,3),
(3,1),
(3,4),
(4,3),
(4,5),
(5,2),
(5,4),
(6,1),
(6,5),
(7,3),
(7,4),
(8,2),
(8,5),
(9,1),
(9,3),
(10,4),
(10,5);

select*from event_category;

---------------------------------------------------------------------------------------------------------------------------------------------------
#11 speakers 
create table speakers (
speaker_id int,
speaker_name varchar(50),
topic varchar(50),
event_name varchar(50));


---------------------------------------------------------------------------------------------------------------------------------------------------
#12 sponsors

create table sponsors(
sponsor_id int,
sponsor_name varchar(50),
amount decimal(10,2),
event_name varchar(50));

#inserting sponsers values

INSERT INTO sponsors VALUES
(1,'TechCorp',50000.00,'Tech Fest'),
(2,'SkyNet Solutions',30000.00,'AI Conference'),
(3,'GreenWorld Pvt Ltd',25000.00,'Eco Summit'),
(4,'FutureSoft',40000.00,'Hackathon 2026'),
(5,'Bright Ads',15000.00,'Cultural Fest'),
(6,'MegaBuild',35000.00,'Business Meet'),
(7,'EduSmart Academy',20000.00,'Education Expo');
select*from sponsors;



---------------------------------------------------------------------------------------------------------------------------------------------------
#13 feedback
create table feedback(
participant_name varchar(50),
event_name varchar(50),
rating int check(rating<=5),
comments varchar(100));

#inserting feedback values
insert into feedback values
('Arun','Tech Fest',5,'Excellent event'),
('Priya','AI Conference',4,'Very informative'),
('Karthik','Eco Summit',5,'Great awareness program'),
('Divya','Hackathon 2026',4,'Well organized'),
('Rahul','Cultural Fest',3,'Good performance'),
('Sneha','Business Meet',4,'Useful networking'),
('Vijay','Education Expo',5,'Very helpful'),
('Meena','Tech Fest',4,'Nice sessions'),
('Sanjay','AI Conference',5,'Loved it'),
('Anitha','Eco Summit',3,'Could improve arrangements'),
('Ramesh','Hackathon 2026',5,'Exciting competition'),
('Lakshmi','Cultural Fest',4,'Enjoyed a lot'),
('Manoj','Business Meet',3,'Average experience'),
('Keerthi','Education Expo',5,'Very informative'),
('Prakash','Tech Fest',4,'Good speakers'),
('Nisha','AI Conference',5,'Great content'),
('Harish','Eco Summit',4,'Well conducted'),
('Swathi','Hackathon 2026',5,'Amazing teamwork'),
('Gokul','Cultural Fest',2,'Sound issues'),
('Pooja','Business Meet',4,'Nice management'),
('Ajay','Education Expo',5,'Very useful'),
('Deepa','Tech Fest',3,'Good but crowded'),
('Suresh','AI Conference',4,'Nice arrangements'),
('Gayathri','Eco Summit',5,'Loved the concept'),
('Dinesh','Hackathon 2026',4,'Great experience'),
('Bhavya','Cultural Fest',5,'Fantastic show'),
('Kiran','Business Meet',3,'Average planning'),
('Monika','Education Expo',4,'Helpful sessions'),
('Aravind','Tech Fest',5,'Super event'),
('Shalini','AI Conference',4,'Very engaging');

select*from feedback;

----------------------------------------------------------------------------------------------------------------------------------------------------
#14 cerificates
CREATE TABLE certificates (
certificate_no INT,
participant_name VARCHAR(50),
event_name VARCHAR(50),
issue_date DATE
);
#inserting certificates values
insert into certificates values
(1,'Arun','Tech Fest','2026-01-10'),
(2,'Priya','AI Conference','2026-01-12'),
(3,'Karthik','Eco Summit','2026-01-15'),
(4,'Divya','Hackathon 2026','2026-01-18'),
(5,'Rahul','Cultural Fest','2026-01-20'),
(6,'Sneha','Business Meet','2026-01-22'),
(7,'Vijay','Education Expo','2026-01-25'),
(8,'Meena','Tech Fest','2026-01-26'),
(9,'Sanjay','AI Conference','2026-01-28'),
(10,'Anitha','Eco Summit','2026-02-01'),
(11,'Ramesh','Hackathon 2026','2026-02-03'),
(12,'Lakshmi','Cultural Fest','2026-02-05'),
(13,'Manoj','Business Meet','2026-02-07'),
(14,'Keerthi','Education Expo','2026-02-10'),
(15,'Prakash','Tech Fest','2026-02-12'),
(16,'Nisha','AI Conference','2026-02-14'),
(17,'Harish','Eco Summit','2026-02-16'),
(18,'Swathi','Hackathon 2026','2026-02-18'),
(19,'Gokul','Cultural Fest','2026-02-20'),
(20,'Pooja','Business Meet','2026-02-22'),
(21,'Ajay','Education Expo','2026-02-25'),
(22,'Deepa','Tech Fest','2026-02-27'),
(23,'Suresh','AI Conference','2026-03-01'),
(24,'Gayathri','Eco Summit','2026-03-03'),
(25,'Dinesh','Hackathon 2026','2026-03-05'),
(26,'Bhavya','Cultural Fest','2026-03-07'),
(27,'Kiran','Business Meet','2026-03-09'),
(28,'Monika','Education Expo','2026-03-11'),
(29,'Aravind','Tech Fest','2026-03-13'),
(30,'Shalini','AI Conference','2026-03-15'),
(31,'Varun','Eco Summit','2026-03-17'),
(32,'Reshma','Hackathon 2026','2026-03-19'),
(33,'Tarun','Cultural Fest','2026-03-21'),
(34,'Ishwarya','Business Meet','2026-03-23'),
(35,'Naveen','Education Expo','2026-03-25'),
(36,'Janaki','Tech Fest','2026-03-27'),
(37,'Vignesh','AI Conference','2026-03-29'),
(38,'Ritika','Eco Summit','2026-03-31'),
(39,'Sathish','Hackathon 2026','2026-04-02'),
(40,'Preethi','Cultural Fest','2026-04-04');
select*from certificates;

----------------------------------------------------------------------------------------------------------------------------------------------------
 
 #15 staff
 

CREATE TABLE staff (
staff_name VARCHAR(50),
role VARCHAR(50),
event_name VARCHAR(50),
phone VARCHAR(15)
);



insert into staff values
('Arun Kumar','Event Coordinator','Tech Fest','9876543210'),
('Priya Sharma','Volunteer','AI Conference','9876543211'),
('Karthik Raj','Technical Head','Hackathon 2026','9876543212'),
('Divya R','Marketing Lead','Cultural Fest','9876543213'),
('Rahul S','Logistics Manager','Business Meet','9876543214'),
('Sneha M','Registration Incharge','Education Expo','9876543215'),
('Vijay K','Security Head','Eco Summit','9876543216'),
('Meena L','Stage Manager','Tech Fest','9876543217'),
('Sanjay P','Technical Support','AI Conference','9876543218'),
('Anitha D','Volunteer','Eco Summit','9876543219'),
('Ramesh T','Event Manager','Hackathon 2026','9876543220'),
('Lakshmi V','Decoration Head','Cultural Fest','9876543221'),
('Manoj B','Finance Coordinator','Business Meet','9876543222'),
('Keerthi N','Help Desk','Education Expo','9876543223'),
('Prakash G','Technical Support','Tech Fest','9876543224'),
('Nisha A','Volunteer','AI Conference','9876543225'),
('Harish C','Logistics Assistant','Eco Summit','9876543226'),
('Swathi R','Event Coordinator','Hackathon 2026','9876543227'),
('Gokul M','Marketing Executive','Cultural Fest','9876543228'),
('Pooja S','Registration Incharge','Business Meet','9876543229');

select*from staff;
----------------------------------------------------------------------------------------------------------------------------------------------------
#views table
create view paid_payments as
select registration_id, amount, payment_method
from payments
where status = 'Paid';
select*from paid_payments;
---------------------------------------------------------------------------------------------------------------------------------------------------
#trigger
Delimiter //
CREATE TRIGGER check_rating
BEFORE INSERT ON feedback
FOR EACH ROW
BEGIN
   IF NEW.rating > 5 THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Rating cannot be more than 5';
   END IF;
END//
Delimiter ;

---------------------------------------------------------------------------------------------------------------------------------------------------
use event_management;

#1 usertable
create table users(
user_id int primary key ,
name varchar(50),
email varchar(50) unique,
role varchar(20));

select*from users;

#inserting usertable values

insert into users (user_id,name,email,role) values
(1,'Arun','arun1@gmail.com','admin'),
(2,'Meena','meena2@gmail.com','organizer'),
(3,'Ravi','ravi3@gmail.com','organizer'),
(4,'Divya','divya4@gmail.com','admin'),
(5,'Karthik','karthik5@gmail.com','organizer'),
(6,'Suresh','suresh6@gmail.com','organizer'),
(7,'Priya','priya7@gmail.com','admin'),
(8,'Vignesh','vignesh8@gmail.com','organizer'),
(9,'Nisha','nisha9@gmail.com','organizer'),
(10,'Rahul','rahul10@gmail.com','admin'),
(11,'Anitha','anitha11@gmail.com','organizer'),
(12,'Bala','bala12@gmail.com','organizer'),
(13,'Charan','charan13@gmail.com','admin'),
(14,'Dinesh','dinesh14@gmail.com','organizer'),
(15,'Esha','esha15@gmail.com','organizer'),
(16,'Farhan','farhan16@gmail.com','admin'),
(17,'Gokul','gokul17@gmail.com','organizer'),
(18,'Harini','harini18@gmail.com','organizer'),
(19,'Irfan','irfan19@gmail.com','admin'),
(20,'Janani','janani20@gmail.com','organizer'),
(21,'Kiran','kiran21@gmail.com','organizer'),
(22,'Lavanya','lavanya22@gmail.com','admin'),
(23,'Manoj','manoj23@gmail.com','organizer'),
(24,'Nandhini','nandhini24@gmail.com','organizer'),
(25,'Omprakash','om25@gmail.com','admin'),
(26,'Pavithra','pavi26@gmail.com','organizer'),
(27,'Qureshi','qureshi27@gmail.com','organizer'),
(28,'Ramesh','ramesh28@gmail.com','admin'),
(29,'Saranya','saranya29@gmail.com','organizer'),
(30,'Tamil','tamil30@gmail.com','organizer'),
(31,'Uday','uday31@gmail.com','admin'),
(32,'Varsha','varsha32@gmail.com','organizer'),
(33,'Wasim','wasim33@gmail.com','organizer'),
(34,'Xavier','xavier34@gmail.com','admin'),
(35,'Yamini','yamini35@gmail.com','organizer'),
(36,'Zahir','zahir36@gmail.com','organizer'),
(37,'Ajith','ajith37@gmail.com','admin'),
(38,'Bhavya','bhavya38@gmail.com','organizer'),
(39,'Celine','celine39@gmail.com','organizer'),
(40,'Dev','dev40@gmail.com','admin'),
(41,'Elango','elango41@gmail.com','organizer'),
(42,'Fathima','fathima42@gmail.com','organizer'),
(43,'Ganesh','ganesh43@gmail.com','admin'),
(44,'Hema','hema44@gmail.com','organizer'),
(45,'Indhu','indhu45@gmail.com','organizer'),
(46,'Jagan','jagan46@gmail.com','admin'),
(47,'Keerthi','keerthi47@gmail.com','organizer'),
(48,'Logesh','logesh48@gmail.com','organizer'),
(49,'Muthu','muthu49@gmail.com','admin'),
(50,'Naveen','naveen50@gmail.com','organizer');
select*from users;
-----------------------------------------------------------------------------------------------------------------------------------------------------
#2 admin table
create table admin(
admin_id int primary key auto_increment,
user_id int,
foreign key (user_id) references users(user_id));

#2 inserting values in admin table
INSERT INTO admin (user_id) VALUES
(1),(4),(7),(10),(13),
(16),(19),(22),(25),(28),
(31),(34),(37),(40),(43),
(46),(49);
select*from admin; 



---------------------------------------------------------------------------------------------------------------------------------------------------
#3 organizers
create table organizers(
organizer_id int primary key auto_increment,
user_id int,
experience int,
foreign key (user_id) references users (user_id));
# inserting oraganizers 
INSERT INTO organizers (user_id,experience) VALUES
(2,3),(3,5),(5,2),(6,4),(8,6),
(9,3),(11,7),(12,2),(14,5),(15,4),
(17,6),(18,3),(20,5),(21,2),(23,4),
(24,6),(26,3),(27,5),(29,2),(30,4),
(32,7),(33,3),(35,5),(36,2),(38,4),
(39,6),(41,3),(42,5),(44,2),(45,4),
(47,6),(48,3),(50,5);

select*from organizers;
--------------------------------------------------------------------------------------------------------------------------------------------------------
#4 venues 
create table venues(
venue_id int primary key auto_increment,
venue_name varchar(50),
location varchar(50));

# inserting venues
insert into venues (venue_name,location) values
('Grand Hall','Chennai'),
('City Center','Coimbatore'),
('Royal Palace','Madurai'),
('Expo Arena','Trichy'),
('Sky Lounge','Salem'),
('Ocean View','Pondicherry'),
('Green Park','Erode'),
('Sunshine Auditorium','Vellore'),
('Metro Convention Center','Tirunelveli'),
('Silver Oak Hall','Thanjavur');
select*from venues;

---------------------------------------------------------------------------------------------------------------------------------------------------------
#5 events 
create table events(
event_id int primary key auto_increment,
event_name varchar(50),
event_date date,
capacity int check(capacity<=50),
venue_id int,
foreign key(venue_id) references venues(venue_id));


#inserting events values


insert into events (event_name,event_date,capacity,venue_id) values
('Tech Summit','2026-04-10',50,1),
('Music Fest','2026-05-12',40,2),
('Startup Meet','2026-06-15',45,3),
('AI Conference','2026-07-20',50,4),
('Cultural Night','2026-08-10',35,5),
('Business Expo','2026-09-05',30,6),
('Coding Workshop','2026-10-11',25,7),
('Dance Competition','2026-11-18',50,8),
('Marketing Seminar','2026-12-03',20,9),
('Robotics Challenge','2027-01-15',50,10);

select*from events;
----------------------------------------------------------------------------------------------------------------------------------------------------------
#6 participants
create table participants(
participant_id int primary key auto_increment,
name varchar(50),
email varchar(50));

#inserting participants values

insert into participants (name,email) values
('Aarav','aarav1@gmail.com'),
('Diya','diya2@gmail.com'),
('Kavin','kavin3@gmail.com'),
('Ishita','ishita4@gmail.com'),
('Rohan','rohan5@gmail.com'),
('Ananya','ananya6@gmail.com'),
('Vikram','vikram7@gmail.com'),
('Meera','meera8@gmail.com'),
('Arjun','arjun9@gmail.com'),
('Pooja','pooja10@gmail.com'),
('Surya','surya11@gmail.com'),
('Nithya','nithya12@gmail.com'),
('Aditya','aditya13@gmail.com'),
('Sneha','sneha14@gmail.com'),
('Rahul','rahul15@gmail.com'),
('Keerthana','keerthana16@gmail.com'),
('Manish','manish17@gmail.com'),
('Divya','divya18@gmail.com'),
('Karthi','karthi19@gmail.com'),
('Lavanya','lavanya20@gmail.com'),
('Sanjay','sanjay21@gmail.com'),
('Harsha','harsha22@gmail.com'),
('Pradeep','pradeep23@gmail.com'),
('Swathi','swathi24@gmail.com'),
('Girish','girish25@gmail.com'),
('Deepa','deepa26@gmail.com'),
('Yash','yash27@gmail.com'),
('Monika','monika28@gmail.com'),
('Naveen','naveen29@gmail.com'),
('Bhavana','bhavana30@gmail.com'),
('Ajay','ajay31@gmail.com'),
('Ritika','ritika32@gmail.com'),
('Vimal','vimal33@gmail.com'),
('Sowmya','sowmya34@gmail.com'),
('Tarun','tarun35@gmail.com'),
('Aishwarya','aishwarya36@gmail.com'),
('Kishore','kishore37@gmail.com'),
('Janani','janani38@gmail.com'),
('Ramesh','ramesh39@gmail.com'),
('Shalini','shalini40@gmail.com'),
('Varun','varun41@gmail.com'),
('Preethi','preethi42@gmail.com'),
('Aravind','aravind43@gmail.com'),
('Nandha','nandha44@gmail.com'),
('Tejas','tejas45@gmail.com'),
('Ila','ila46@gmail.com'),
('Dharun','dharun47@gmail.com'),
('Madhavi','madhavi48@gmail.com'),
('Lokesh','lokesh49@gmail.com'),
('Pavithra','pavithra50@gmail.com');

select*from participants;
--------------------------------------------------------------------------------------------------------------------------------------------------------
#7 registrations
create table registrations(
participation_id int,
event_id int,
registration_date date);

#inserting registrations
INSERT INTO registrations (participation_id,event_id,registration_date) VALUES
(1,1,'2026-03-01'),
(2,1,'2026-03-01'),
(3,2,'2026-03-01'),
(4,2,'2026-03-02'),
(5,3,'2026-03-02'),
(6,3,'2026-03-02'),
(7,4,'2026-03-03'),
(8,4,'2026-03-03'),
(9,5,'2026-03-03'),
(10,5,'2026-03-04'),
(11,6,'2026-03-04'),
(12,6,'2026-03-04'),
(13,7,'2026-03-05'),
(14,7,'2026-03-05'),
(15,8,'2026-03-05'),
(16,8,'2026-03-06'),
(17,9,'2026-03-06'),
(18,9,'2026-03-06'),
(19,10,'2026-03-07'),
(20,10,'2026-03-07'),
(21,1,'2026-03-08'),
(22,2,'2026-03-08'),
(23,3,'2026-03-08'),
(24,4,'2026-03-09'),
(25,5,'2026-03-09'),
(26,6,'2026-03-09'),
(27,7,'2026-03-10'),
(28,8,'2026-03-10'),
(29,9,'2026-03-10'),
(30,10,'2026-03-11'),
(31,1,'2026-03-11'),
(32,2,'2026-03-11'),
(33,3,'2026-03-12'),
(34,4,'2026-03-12'),
(35,5,'2026-03-12'),
(36,6,'2026-03-13'),
(37,7,'2026-03-13'),
(38,8,'2026-03-13'),
(39,9,'2026-03-14'),
(40,10,'2026-03-14'),
(41,1,'2026-03-14'),
(42,2,'2026-03-15'),
(43,3,'2026-03-15'),
(44,4,'2026-03-15'),
(45,5,'2026-03-16'),
(46,6,'2026-03-16'),
(47,7,'2026-03-16'),
(48,8,'2026-03-17'),
(49,9,'2026-03-17'),
(50,10,'2026-03-17'),
(1,2,'2026-03-18'),
(2,3,'2026-03-18'),
(3,4,'2026-03-18'),
(4,5,'2026-03-19'),
(5,6,'2026-03-19'),
(6,7,'2026-03-19'),
(7,8,'2026-03-20'),
(8,9,'2026-03-20'),
(9,10,'2026-03-20'),
(10,1,'2026-03-21');
select*from registrations;

----------------------------------------------------------------------------------------------------------------------------------------------------------
#8 payments table
create table payments(
payment_id int,
registration_id int,
amount decimal(10,2),
payment_method varchar(20),
status varchar(20));

#inserting payments values
insert into payments (registration_id,amount,payment_method,status) values
(1,500.00,'UPI','Paid'),
(2,500.00,'Card','Paid'),
(3,600.00,'Cash','Paid'),
(4,450.00,'UPI','Unpaid'),
(5,500.00,'Card','Paid'),
(6,700.00,'UPI','Paid'),
(7,500.00,'Cash','Unpaid'),
(8,650.00,'Card','Paid'),
(9,500.00,'UPI','Paid'),
(10,550.00,'Card','Unpaid'),

(11,600.00,'Cash','Paid'),
(12,500.00,'UPI','Paid'),
(13,450.00,'Card','Unpaid'),
(14,700.00,'Cash','Paid'),
(15,500.00,'UPI','Paid'),
(16,650.00,'Card','Unpaid'),
(17,500.00,'Cash','Paid'),
(18,600.00,'UPI','Paid'),
(19,550.00,'Card','Unpaid'),
(20,500.00,'Cash','Paid'),

(21,700.00,'UPI','Paid'),
(22,500.00,'Card','Unpaid'),
(23,600.00,'Cash','Paid'),
(24,450.00,'UPI','Paid'),
(25,500.00,'Card','Unpaid'),
(26,650.00,'Cash','Paid'),
(27,500.00,'UPI','Paid'),
(28,600.00,'Card','Unpaid'),
(29,550.00,'Cash','Paid'),
(30,500.00,'UPI','Paid'),

(31,700.00,'Card','Unpaid'),
(32,500.00,'Cash','Paid'),
(33,600.00,'UPI','Paid'),
(34,450.00,'Card','Unpaid'),
(35,500.00,'Cash','Paid'),
(36,650.00,'UPI','Paid'),
(37,500.00,'Card','Unpaid'),
(38,600.00,'Cash','Paid'),
(39,550.00,'UPI','Paid'),
(40,500.00,'Card','Unpaid'),

(41,700.00,'Cash','Paid'),
(42,500.00,'UPI','Paid'),
(43,600.00,'Card','Unpaid'),
(44,450.00,'Cash','Paid'),
(45,500.00,'UPI','Paid'),
(46,650.00,'Card','Unpaid'),
(47,500.00,'Cash','Paid'),
(48,600.00,'UPI','Paid'),
(49,550.00,'Card','Unpaid'),
(50,500.00,'Cash','Paid'),

(51,700.00,'UPI','Paid'),
(52,500.00,'Card','Unpaid'),
(53,600.00,'Cash','Paid'),
(54,450.00,'UPI','Paid'),
(55,500.00,'Card','Unpaid'),
(56,650.00,'Cash','Paid'),
(57,500.00,'UPI','Paid'),
(58,600.00,'Card','Unpaid'),
(59,550.00,'Cash','Paid'),
(60,500.00,'UPI','Paid');


---------------------------------------------------------------------------------------------------------------------------------------------------
#9 categories

INSERT INTO payments (registration_id,amount,payment_method,status) VALUES
(1,500.00,'UPI','Paid'),
(2,500.00,'Card','Paid'),
(3,600.00,'Cash','Paid'),
(4,450.00,'UPI','Unpaid'),
(5,500.00,'Card','Paid'),
(6,700.00,'UPI','Paid'),
(7,500.00,'Cash','Unpaid'),
(8,650.00,'Card','Paid'),
(9,500.00,'UPI','Paid'),
(10,550.00,'Card','Unpaid'),

(11,600.00,'Cash','Paid'),
(12,500.00,'UPI','Paid'),
(13,450.00,'Card','Unpaid'),
(14,700.00,'Cash','Paid'),
(15,500.00,'UPI','Paid'),
(16,650.00,'Card','Unpaid'),
(17,500.00,'Cash','Paid'),
(18,600.00,'UPI','Paid'),
(19,550.00,'Card','Unpaid'),
(20,500.00,'Cash','Paid'),

(21,700.00,'UPI','Paid'),
(22,500.00,'Card','Unpaid'),
(23,600.00,'Cash','Paid'),
(24,450.00,'UPI','Paid'),
(25,500.00,'Card','Unpaid'),
(26,650.00,'Cash','Paid'),
(27,500.00,'UPI','Paid'),
(28,600.00,'Card','Unpaid'),
(29,550.00,'Cash','Paid'),
(30,500.00,'UPI','Paid'),

(31,700.00,'Card','Unpaid'),
(32,500.00,'Cash','Paid'),
(33,600.00,'UPI','Paid'),
(34,450.00,'Card','Unpaid'),
(35,500.00,'Cash','Paid'),
(36,650.00,'UPI','Paid'),
(37,500.00,'Card','Unpaid'),
(38,600.00,'Cash','Paid'),
(39,550.00,'UPI','Paid'),
(40,500.00,'Card','Unpaid'),

(41,700.00,'Cash','Paid'),
(42,500.00,'UPI','Paid'),
(43,600.00,'Card','Unpaid'),
(44,450.00,'Cash','Paid'),
(45,500.00,'UPI','Paid'),
(46,650.00,'Card','Unpaid'),
(47,500.00,'Cash','Paid'),
(48,600.00,'UPI','Paid'),
(49,550.00,'Card','Unpaid'),
(50,500.00,'Cash','Paid'),

(51,700.00,'UPI','Paid'),
(52,500.00,'Card','Unpaid'),
(53,600.00,'Cash','Paid'),
(54,450.00,'UPI','Paid'),
(55,500.00,'Card','Unpaid'),
(56,650.00,'Cash','Paid'),
(57,500.00,'UPI','Paid'),
(58,600.00,'Card','Unpaid'),
(59,550.00,'Cash','Paid'),
(60,500.00,'UPI','Paid');
select*from payments;


--------------------------------------------------------------------------------------------------------------------------------------------------
#10 event_category

create table event_category(
event_id int,
category_id int);

#inserting categories values
insert into event_category (event_id,category_id) values
(1,1),
(1,2),
(2,2),
(2,3),
(3,1),
(3,4),
(4,3),
(4,5),
(5,2),
(5,4),
(6,1),
(6,5),
(7,3),
(7,4),
(8,2),
(8,5),
(9,1),
(9,3),
(10,4),
(10,5);

select*from event_category;

---------------------------------------------------------------------------------------------------------------------------------------------------
#11 speakers 
create table speakers (
speaker_id int,
speaker_name varchar(50),
topic varchar(50),
event_name varchar(50));


---------------------------------------------------------------------------------------------------------------------------------------------------
#12 sponsors

create table sponsors(
sponsor_id int,
sponsor_name varchar(50),
amount decimal(10,2),
event_name varchar(50));

#inserting sponsers values

INSERT INTO sponsors VALUES
(1,'TechCorp',50000.00,'Tech Fest'),
(2,'SkyNet Solutions',30000.00,'AI Conference'),
(3,'GreenWorld Pvt Ltd',25000.00,'Eco Summit'),
(4,'FutureSoft',40000.00,'Hackathon 2026'),
(5,'Bright Ads',15000.00,'Cultural Fest'),
(6,'MegaBuild',35000.00,'Business Meet'),
(7,'EduSmart Academy',20000.00,'Education Expo');
select*from sponsors;



---------------------------------------------------------------------------------------------------------------------------------------------------
#13 feedback
create table feedback(
participant_name varchar(50),
event_name varchar(50),
rating int check(rating<=5),
comments varchar(100));

#inserting feedback values
insert into feedback values
('Arun','Tech Fest',5,'Excellent event'),
('Priya','AI Conference',4,'Very informative'),
('Karthik','Eco Summit',5,'Great awareness program'),
('Divya','Hackathon 2026',4,'Well organized'),
('Rahul','Cultural Fest',3,'Good performance'),
('Sneha','Business Meet',4,'Useful networking'),
('Vijay','Education Expo',5,'Very helpful'),
('Meena','Tech Fest',4,'Nice sessions'),
('Sanjay','AI Conference',5,'Loved it'),
('Anitha','Eco Summit',3,'Could improve arrangements'),
('Ramesh','Hackathon 2026',5,'Exciting competition'),
('Lakshmi','Cultural Fest',4,'Enjoyed a lot'),
('Manoj','Business Meet',3,'Average experience'),
('Keerthi','Education Expo',5,'Very informative'),
('Prakash','Tech Fest',4,'Good speakers'),
('Nisha','AI Conference',5,'Great content'),
('Harish','Eco Summit',4,'Well conducted'),
('Swathi','Hackathon 2026',5,'Amazing teamwork'),
('Gokul','Cultural Fest',2,'Sound issues'),
('Pooja','Business Meet',4,'Nice management'),
('Ajay','Education Expo',5,'Very useful'),
('Deepa','Tech Fest',3,'Good but crowded'),
('Suresh','AI Conference',4,'Nice arrangements'),
('Gayathri','Eco Summit',5,'Loved the concept'),
('Dinesh','Hackathon 2026',4,'Great experience'),
('Bhavya','Cultural Fest',5,'Fantastic show'),
('Kiran','Business Meet',3,'Average planning'),
('Monika','Education Expo',4,'Helpful sessions'),
('Aravind','Tech Fest',5,'Super event'),
('Shalini','AI Conference',4,'Very engaging');

select*from feedback;

----------------------------------------------------------------------------------------------------------------------------------------------------
#14 cerificates
CREATE TABLE certificates (
certificate_no INT,
participant_name VARCHAR(50),
event_name VARCHAR(50),
issue_date DATE
);
#inserting certificates values
insert into certificates values
(1,'Arun','Tech Fest','2026-01-10'),
(2,'Priya','AI Conference','2026-01-12'),
(3,'Karthik','Eco Summit','2026-01-15'),
(4,'Divya','Hackathon 2026','2026-01-18'),
(5,'Rahul','Cultural Fest','2026-01-20'),
(6,'Sneha','Business Meet','2026-01-22'),
(7,'Vijay','Education Expo','2026-01-25'),
(8,'Meena','Tech Fest','2026-01-26'),
(9,'Sanjay','AI Conference','2026-01-28'),
(10,'Anitha','Eco Summit','2026-02-01'),
(11,'Ramesh','Hackathon 2026','2026-02-03'),
(12,'Lakshmi','Cultural Fest','2026-02-05'),
(13,'Manoj','Business Meet','2026-02-07'),
(14,'Keerthi','Education Expo','2026-02-10'),
(15,'Prakash','Tech Fest','2026-02-12'),
(16,'Nisha','AI Conference','2026-02-14'),
(17,'Harish','Eco Summit','2026-02-16'),
(18,'Swathi','Hackathon 2026','2026-02-18'),
(19,'Gokul','Cultural Fest','2026-02-20'),
(20,'Pooja','Business Meet','2026-02-22'),
(21,'Ajay','Education Expo','2026-02-25'),
(22,'Deepa','Tech Fest','2026-02-27'),
(23,'Suresh','AI Conference','2026-03-01'),
(24,'Gayathri','Eco Summit','2026-03-03'),
(25,'Dinesh','Hackathon 2026','2026-03-05'),
(26,'Bhavya','Cultural Fest','2026-03-07'),
(27,'Kiran','Business Meet','2026-03-09'),
(28,'Monika','Education Expo','2026-03-11'),
(29,'Aravind','Tech Fest','2026-03-13'),
(30,'Shalini','AI Conference','2026-03-15'),
(31,'Varun','Eco Summit','2026-03-17'),
(32,'Reshma','Hackathon 2026','2026-03-19'),
(33,'Tarun','Cultural Fest','2026-03-21'),
(34,'Ishwarya','Business Meet','2026-03-23'),
(35,'Naveen','Education Expo','2026-03-25'),
(36,'Janaki','Tech Fest','2026-03-27'),
(37,'Vignesh','AI Conference','2026-03-29'),
(38,'Ritika','Eco Summit','2026-03-31'),
(39,'Sathish','Hackathon 2026','2026-04-02'),
(40,'Preethi','Cultural Fest','2026-04-04');
select*from certificates;

----------------------------------------------------------------------------------------------------------------------------------------------------
 
 #15 staff
 

CREATE TABLE staff (
staff_name VARCHAR(50),
role VARCHAR(50),
event_name VARCHAR(50),
phone VARCHAR(15)
);



insert into staff values
('Arun Kumar','Event Coordinator','Tech Fest','9876543210'),
('Priya Sharma','Volunteer','AI Conference','9876543211'),
('Karthik Raj','Technical Head','Hackathon 2026','9876543212'),
('Divya R','Marketing Lead','Cultural Fest','9876543213'),
('Rahul S','Logistics Manager','Business Meet','9876543214'),
('Sneha M','Registration Incharge','Education Expo','9876543215'),
('Vijay K','Security Head','Eco Summit','9876543216'),
('Meena L','Stage Manager','Tech Fest','9876543217'),
('Sanjay P','Technical Support','AI Conference','9876543218'),
('Anitha D','Volunteer','Eco Summit','9876543219'),
('Ramesh T','Event Manager','Hackathon 2026','9876543220'),
('Lakshmi V','Decoration Head','Cultural Fest','9876543221'),
('Manoj B','Finance Coordinator','Business Meet','9876543222'),
('Keerthi N','Help Desk','Education Expo','9876543223'),
('Prakash G','Technical Support','Tech Fest','9876543224'),
('Nisha A','Volunteer','AI Conference','9876543225'),
('Harish C','Logistics Assistant','Eco Summit','9876543226'),
('Swathi R','Event Coordinator','Hackathon 2026','9876543227'),
('Gokul M','Marketing Executive','Cultural Fest','9876543228'),
('Pooja S','Registration Incharge','Business Meet','9876543229');

select*from staff;
----------------------------------------------------------------------------------------------------------------------------------------------------
#views table
create view paid_payments as
select registration_id, amount, payment_method
from payments
where status = 'Paid';
select*from paid_payments;
---------------------------------------------------------------------------------------------------------------------------------------------------
#trigger
Delimiter //
CREATE TRIGGER check_rating
BEFORE INSERT ON feedback
FOR EACH ROW
BEGIN
   IF NEW.rating > 5 THEN
      SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Rating cannot be more than 5';
   END IF;
END//
Delimiter ;

--------------------------------------------------------------------------------------------------------------------------------------------------
#-----------------------------**------------------------------------------------------**-----------------------------------------------**-------------
#1.
SELECT u.name, u.email
FROM users u
JOIN admin a ON u.user_id = a.user_id;
#2. 
SELECT u.name, o.experience
FROM users u
JOIN organizers o ON u.user_id = o.user_id;

#3.
SELECT COUNT(*) AS total_events FROM events;

#4.
SELECT COUNT(*) 
FROM registrations
WHERE event_id = 1;

#5.
SELECT COUNT(*) 
FROM registrations
WHERE event_id = 1;

#6
SELECT * FROM paid_payments;

#7
SELECT SUM(amount) 
FROM payments
WHERE status='Paid';

#8
SELECT MAX(amount) FROM payments;

#9
SELECT AVG(rating) FROM feedback;
#10.
SELECT e.event_name
FROM events e
JOIN venues v ON e.venue_id = v.venue_id
WHERE v.location='Chennai';
#11.
SELECT event_id, COUNT(*) AS total
FROM registrations
GROUP BY event_id;

#12.
SELECT event_id, COUNT(*) AS total
FROM registrations
GROUP BY event_id;


#13
SELECT * FROM payments
WHERE status='Unpaid';
