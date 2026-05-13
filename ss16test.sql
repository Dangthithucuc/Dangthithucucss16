create database CarRentalManagement;
use CarRentalManagement;

drop table if exists payments;
drop table if exists rentals;
drop table if exists maintenance_logs;
drop table if exists clients;
drop table if exists vehicles;


create table vehicles (
    vehicle_id varchar(10) primary key,
    vehicle_name varchar(100) not null,
    vehicle_type varchar(100) not null,
    daily_rate decimal(10,2) not null check(daily_rate > 0),
    status enum('Available', 'Rented', 'Maintenance') default 'Available'
);


create table clients (
    client_id varchar(10) primary key,
    full_name varchar(100) not null,
    citizen_id varchar(20) unique not null,
    phone_number varchar(15) not null,
    register_date datetime default current_timestamp
);


create table rentals (
    rental_id varchar(10) primary key,
    start_date date not null,
    expected_return_date date,
    total_amount decimal(10,2),
    status enum('Active', 'Completed', 'Cancelled') default 'Active',

    vehicle_id varchar(10),
    client_id varchar(10),

    foreign key (vehicle_id) references vehicles(vehicle_id),
    foreign key (client_id) references clients(client_id)
);


create table payments (
    payment_id varchar(10) primary key,
    payment_date date not null,
    amount decimal(10,2) not null,
    method enum('Cash', 'Card', 'Transfer'),

    rental_id varchar(10),

    foreign key (rental_id) references rentals(rental_id)
);


create table maintenance_logs (
    log_id int primary key auto_increment,
    description text,
    maintenance_date date,
    cost decimal(10,2) default 0 check(cost >= 0),

    vehicle_id varchar(10),

    foreign key (vehicle_id) references vehicles(vehicle_id)
);


insert into vehicles
values
('V001', 'Toyota Vios', 'Sedan', 700000, 'Available'),
('V002', 'Hyundai Tucson', 'SUV', 1200000, 'Rented'),
('V003', 'Ford Transit', 'Van', 1800000, 'Available'),
('V004', 'Mazda CX5', 'SUV', 1300000, 'Maintenance'),
('V005', 'Kia Morning', 'Hatchback', 500000, 'Available');


insert into clients
values
('C001', 'Nguyen Van An', '001199900001', '0901112223', '2024-01-15'),
('C002', 'Tran Thi Bich', '001198800002', '0988877766', '2024-06-20'),
('C003', 'Le Hoang Nam', '001200000003', '0903334445', '2025-03-10'),
('C004', 'Nguyen Minh Duc', '001199500004', '0355556667', '2023-12-05'),
('C005', 'Pham Thu Ha', '001200100005', '0779998881', '2026-01-01');


insert into rentals
(rental_id, client_id, vehicle_id, start_date, expected_return_date, total_amount, status)
values
('R001', 'C001', 'V002', '2025-01-10', '2025-01-15', 6000000, 'Active'),

('R002', 'C002', 'V001', '2025-02-05', '2025-02-08', 2100000, 'Completed'),

('R003', 'C003', 'V003', '2025-03-12', '2025-03-15', 5400000, 'Completed'),

('R004', 'C004', 'V005', '2024-12-20', '2024-12-22', 1000000, 'Completed'),

('R005', 'C005', 'V004', '2026-01-05', '2026-01-10', 6500000, 'Cancelled');

insert into payments (payment_id,rental_id,payment_date,amount,method)
values
('P001','R002', '2025-02-08' , 2100000 , 'Cash'),
('P002', 'R003', '2025-03-15', 5400000,  'Transfer'),
('P003', 'R004', '2024-12-22',  1000000,  'Card'),
('P004',  'R001',  '2025-01-10',  3000000 ,'Transfer'),
('P005', 'R005', '2026-01-05',  2000000,'Cash');
insert into maintenance_logs(vehicle_id,description, maintenance_date,cost)
values 
('V004', 'Bao duong dong co', '2025-12-01', 1500000),
('V001', 'Thay dau may', '2023-11-15', 300000),
('V003', 'Kiem tra phanh', '2024-05-20', 700000),
('V005' ,'Ve sinh noi that', '2023-10-10', 200000),
('V002', 'Sua dieu hoa',' 2025-01-05', 900000);
-- phan 2 
-- cau 1 truy van
set sql_safe_updates = 0;
 update vehicles 
 set daily_rate = daily_rate * 1.1
 where vehicle_type = 'SUV';


