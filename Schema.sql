-- Creating the Database AND make it the currently used ONe

CREATE DATABASE car_service_db;
USE car_service_db;

-- Create the tables for the database
CREATE TABLE customer
(customer_id CHAR(7) NOT NULL,
cust_name VARCHAR(25),
cust_phoneno VARCHAR(15),
cust_email VARCHAR(30),
CONSTRAINT pk_cust PRIMARY KEY(customer_id));

CREATE TABLE employee
(employee_id CHAR(5) NOT NULL,
emp_name VARCHAR(25),
emp_phone VARCHAR(15),
grade VARCHAR(20),
CONSTRAINT pk_emp PRIMARY KEY(employee_id));

CREATE TABLE car
(registration VARCHAR(8) NOT NULL,
date_of_manufacture DATE,
mileage INT,
make VARCHAR(15),
model VARCHAR(20),
customer_id CHAR(7) NOT NULL,
CONSTRAINT pk_car PRIMARY KEY(registration));

CREATE TABLE service
(service_id CHAR(9) NOT NULL,
customer_id CHAR(7) NOT NULL,
work_required VARCHAR(100),
registration VARCHAR(8) NOT NULL,
CONSTRAINT pk_service PRIMARY KEY(service_id));

CREATE TABLE time_table(
time_spent TIME,
service_id CHAR(9) NOT NULL,
employee_id CHAR(5),
dropoff_date DATE,
dropoff_time TIME,
next_service DATE);

CREATE TABLE unavailable(
employee_id char(5) NOT NULL,
reason varchar(100),
start date,
end date);

-- Adding foreign keys to establish relatiONs between tables

ALTER TABLE service
ADD CONSTRAINT fk_service_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE,
ADD CONSTRAINT fk_service_car FOREIGN KEY (registration) REFERENCES car(registration);

ALTER TABLE car
ADD CONSTRAINT fk_car FOREIGN KEY (customer_id) REFERENCES customer(customer_id) ON DELETE CASCADE;

ALTER TABLE time_table
ADD CONSTRAINT fk_time_table_service FOREIGN KEY (service_id) REFERENCES service(service_id) ON DELETE CASCADE,
ADD CONSTRAINT fk_time_table_employee FOREIGN KEY (employee_id) REFERENCES employee(employee_id);

-- Populating the DataBase with data FROM Excel Sheet

INSERT INTO employee(employee_id, emp_name, emp_phone, grade)
VALUES("E9274", "Tim Berners-Lee", "+442890469927", "Trainee"),
("E1037", "Edgar F. Codd", "07882751331	", "Mechanic"),
("E7291", "TONy Hoare", "+44717689275", "Apprentice"),
("E4470", "Ada Lovelace", "07811304671	", "Mechanic"),
("E2045", "Grace Hopper", "+447880496206", "Apprentice"),
("E0392", "Edsger Dijkstra", "07751839368", "Senior Mechanic"),
("E2648", "Alan Turing", "02890568482", "Apprentice");

INSERT INTO customer(customer_id, cust_name, cust_email, cust_phoneno)
VALUES
("D13-101", "Bette Davis", "bette.davis@ulster.ac.uk", "41728003"),
("D13-203", "Cary Grant", "bigcary@yahoo.com", "+44417654321"),
("D13-42", "Humphrey Bogart", "bogieh@gmail.com	", "07782751839"),
("D13-R93", "John Wayne", NULL, "02890112233"),
("D14-38", "Katharine Hepburn", "kath_hep29@hotmail.com", NULL),
("D17-022", "Marilyn MONroe", "marilyn@hotmail.com", "+88487618356732"),
("D17-080", "OrsON Welles", "welles.orsON@ulster.ac.uk", "08998736126"),
("R180-05", "Vivien Leigh", "viv.leigh38@gmail.com", "02890289675"),
("D13-51", "Ingrid Bergman", "IngridB@hotmail.com", "66419887654"),
("D13-306", "William Holden", "billyho66@yahoo.com", "+38198322843"),
("L231-12", "Rita Hayworth", "ritah99@outlook.com", "077709873980"),
("D13-R45", "James Stewart", "jimmy_stew@qub.ac.uk", "08770987654"),
("D14-025", "James Dean", "deenj@outlook.com", "+447780276405"),
("D14-16", "Rock HudsON", "rockyh@hotmail.com", NULL),
("D14-V17", "TONy Curtis", "t.curtis@yahoo.com", NULL),
("L231-47", "Elvis Presley", "elvisp@yahoo.com", NULL),
("L231-05", "Burt Lancaster", NULL, "+447781904569"),
("D17-945", "Frank Sinatra", NULL, "08870286004"),
("D17-043", "Deborah Kerr", NULL, "02890672593"),
("R180-61", "Elizabeth Taylor", NULL, "+442891785397"),
("R180-32", "Susan Hayward", "susan.hayward@yahoo.com", NULL),
("D17-R14", "Lana Turner", "lana.turner@yahoo.com", NULL),
("L231-44", "Omar Sharif", "sharifo18@hotmail.com", "00447880708090"),
("D14-37 ", "Natalie Wood", "nattiewood@outlook.com", NULL),
("D14-V77", "Doris Day", "d.day67@hotmail.com", "+4478779297611"),
("D13-R71", "Sean CONnery", "cONnery.sean007@outlook.com", NULL);

INSERT INTO car(customer_id, registration, mileage, make, model, date_of_manufacture)
VALUES
("D13-101", "BJI 111", 45461, "Vauxhall", "Astra", "2016-07-02"),
("D13-42 ", "LV59 OTP",	49904, "Volkswagen", "Polo", "2015-06-30"),
("D14-38 ", "MEZ 8086",	31446, "Subaru", "Impreza", "2017-10-15"),
("D17-022", "GRZ 6511",	21043, "Subaru", "Outback", "2018-04-01"),
("D17-080", "DCZ 1844",	142958, "Nissan", "Qashqai Visia", "2008-03-13"),
("R180-05", "VIM 8955",	25077, "Skoda", "Superb", "2016-10-14"),
("D13-101", "OEZ 1872",	85602, "Alfa Romeo", "Alfasud", "2014-09-22"),
("D13-51 ", "D268 YCF",	9362, "Audi", "A8 TFSI e", "2020-02-07"),
("D13-306", "CJ16 WED",	5903, "Vauxhall", "Corsa-e", "2020-01-27"),
("D17-022", "W85 TTF", 34943, "Nissan", "Micra", "2017-12-12"),
("D13-306", "LLZ 9362",	15033, "Volkswagen", "Golf", "2018-08-30"),
("D17-080", "WVG 673", 7034, "Volvo", "V90", "2019-12-13"),
("L231-12", "R99 YRK", 4766, "BMW", "6 Series Gran Coupe", "2019-11-04"),
("D13-R45", "T779 OLI",	21641, "Ford", "Fiesta 1.25 Zetec", "2016-03-16"),
("D13-51 ", "BEZ 8826",	94006, "Toyota", "Corolla", "2015-05-26"),
("D13-306", "G5 T77", 42743, "Dacia", "Duster", "2017-09-19"),
("D14-025", "STR 9378",	63092, "Skoda", NULL, NULL),
("D14-16 ", "F6 Y886", 18932, "Skoda", "Superb", "2018-12-14"),
("D14-V17", "YR3 67", 11037, "Vauxhall", "Corsa-e", "2019-06-27"),
("L231-47", "DYR 87", 48841, "Toyota", "Corolla", "2016-03-26"),
("L231-05", "SWT 9930",	20026, "Dacia", "Duster", "2018-02-15"),
("D17-945", "D89 Y6", 31604, "Alfa Romeo", "Alfasud", "2016-09-02"),
("D17-043", "Y4 T87", 36480, "Subaru", "Impreza", "2017-11-05"),
("R180-61", "JEZ 7719",	84629, "Dacia", NULL, NULL),
("R180-32", "MEW 783", 22030, "Ford", "Focus", "2017-09-19"),
("D17-R14", "JEA 991", 11729, "Volvo", "V70", "2018-10-13"),
("L231-44", "B56 Y34", 51815, "Vauxhall", "Astra", "2017-07-22"),
("D14-37 ", "FET 6821",	18037, "Nissan", "Qashqai Visia", "2018-09-13"),
("D14-V77", "B82 T56", 37104, "Skoda", "Superb", "2017-10-19"),
("D13-R71", "CEZ 563", 71402, "Volkswagen", "Golf", NULL),
("D13-203", "AF56 WWJ",	76537, "Volkswagen", "Golf", "2014-05-25"),
("D13-R93", "SEZ 5629",	135576, "Skoda", "Superb", "2009-11-26");

INSERT INTO service(service_id, work_required, registration, customer_id)
VALUES
("S2006-101 ", "MOT check-up", "BJI 111", "D13-101"),
("S2006-102 ", "MOT check-up", "AF56 WWJ", "D13-203"),
("S2006-103 ", "Other - Wheel bearing - frONt passengers side", "LV59 OTP", "D13-42 "),
("S2006-104 ", "Other - Not going into third gear. All other gears are okay.", "SEZ 5629", "D13-R93"),
("S2006-105 ", "Annual service", "MEZ 8086", "D14-38 "),
("S2006-106 ", "Other - Rattle in the frONt suspensiON", "GRZ 6511", "D17-022"),
("S2006-107 ", "MOT check-up", "DCZ 1844", "D17-080"),
("S2006-108 ", "MOT check-up", "VIM 8955", "R180-05"),
("S2006-109 ", "Other - Oil leak - looks major", "OEZ 1872", "D13-101"),
("S2006-110 ", "Other - Loses power going up hills. Can not go over 50 mph", "D268 YCF", "D13-51 "),
("S2006-111 ", "Other - Air cONditiONing not working", "CJ16 WED", "D13-306"),
("S2006-112 ", "Other - Grinding noise FROM the brakes AND whirring noise FROM the frONt.", "W85 TTF", "D17-022"),
("S2006-113 ", "Annual service", "LLZ 9362", "D13-306"),
("S2006-114 ", "Other - high pitched whistling noise coming FROM the frONt.", "WVG 673", "D17-080"),
("S2006-115 ", "Other - Filled with diesel - should have been petrol! Will need collected.", "R99 YRK", "L231-12"),
("S2006-116 ", "MOT check-up", "T779 OLI", "D13-R45"),
("S2006-117 ", "Other - FrONt tyres are wearing away ON the inside. Wire is showing.", "BEZ 8826", "D13-51 "),
("S2006-118 ", "Annual service", "G5 T77", "D13-306"),
("S2006-119 ", "Other - Same problem as before - worked for a while, but now not going into first or third gear.", "SEZ 5629", "D13-R93"),
("S2006-120 ", "MOT check-up", "STR 9378", "D14-025"),
("S2006-121 ", "Annual service", "F6 Y886", "D14-16 "),
("S2006-122 ", "Annual service", "YR3 67", "D14-V17"),
("S2006-123 ", "MOT check-up", "DYR 87", "L231-47"),
("S2006-124 ", "Annual service", "SWT 9930", "L231-05"),
("S2006-125 ", "MOT check-up", "D89 Y6", "D17-945"),
("S2006-126 ", "Other - frONt suspensiON has collapsed.", "Y4 T87", "D17-043"),
("S2006-127 ", "MOT check-up", "JEZ 7719", "R180-61"),
("S2006-128 ", "Other - Power steering not working. Very hard to turn the steering wheel.", "MEW 783", "R180-32"),
("S2006-129 ", "Annual service", "JEA 991", "D17-R14"),
("S2006-130 ", "Annual service", "B56 Y34", "L231-44"),
("S2006-131 ", "Annual service", "FET 6821", "D14-37 "),
("S2006-132 ", "Other - nONe of the lights are working", "B82 T56", "D14-V77"),
("S2006-133 ", "MOT check-up", "CEZ 563", "D13-R71"),
("S2006-134 ", "Other - Car not starting", "AF56 WWJ", "D13-203"),
("S2006-135 ", "Other - Now there are grinding sounds FROM gearbox!!!", "SEZ 5629", "D13-R93");

INSERT INTO time_table(service_id, employee_id, time_spent, dropoff_time, dropoff_date, next_service)
values
("S2006-101 ", "E9274", "3:15", "8:30:00", "2020-06-17", "2021-06-21"),
("S2006-101 ", "E1037", "0:45", "8:30:00", "2020-06-17", "2021-06-21"),
("S2006-102 ", "E7291", "4:00", "14:30:00", "2020-06-17", "2021-06-20"),
("S2006-102 ", "E4470", "0:30", "14:30:00", "2020-06-17", "2021-06-20"),
("S2006-103 ", "E2045", "3:30", "8:00:00", "2020-06-17", "2021-06-18"),
("S2006-103 ", "E1037", "6:20", "8:00:00", "2020-06-17", "2021-06-18"),
("S2006-103 ", "E0392", "1:10", "8:00:00", "2020-06-17", "2021-06-18"),
("S2006-104 ", "E9274", "2:25", "7:30:00", "2020-06-17", "2021-06-21"),
("S2006-104 ", "E4470", "9:25", "7:30:00", "2020-06-17", "2021-06-21"),
("S2006-104 ", "E1037", "5:15", "7:30:00", "2020-06-17", "2021-06-21"),
("S2006-105 ", "E2045", "4:20", "8:15:00", "2020-06-17", "2021-06-19"),
("S2006-105 ", "E0392", "1:00", "8:15:00", "2020-06-17", "2021-06-19"),
("S2006-106 ", "E9274", "5:20", "16:30:00", "2020-06-18", "2021-06-21"),
("S2006-106 ", "E1037", "3:15", "16:30:00", "2020-06-18", "2021-06-21"),
("S2006-107 ", "E9274", "1:15", "8:30:00", "2020-06-18", "2021-06-18"),
("S2006-107 ", "E1037", "4:35", "8:30:00", "2020-06-18", "2021-06-18"),
("S2006-108 ", "E2648", "3:35", "8:00:00", "2020-06-18", "2021-06-19"),
("S2006-108 ", "E4470", "3:35", "8:00:00", "2020-06-18", "2021-06-19"),
("S2006-109 ", "E7291", "4:25", "8:30:00", "2020-06-19", "2021-06-21"),
("S2006-109 ", "E0392", "6:20", "8:30:00", "2020-06-19", "2021-06-21"),
("S2006-109 ", "E1037", "1:15", "8:30:00", "2020-06-19", "2021-06-21"),
("S2006-110 ", "E2648", "2:15", "8:45:00", "2020-06-19", "2021-06-21"),
("S2006-110 ", "E0392", "10:15", "8:45:00", "2020-06-19", "2021-06-21"),
("S2006-110 ", "E1037", "10:15", "8:45:00", "2020-06-19", "2021-06-21"),
("S2006-111 ", "E2045", "5:00", "8:30:00", "2020-06-19", "2021-06-19"),
("S2006-112 ", "E2045", "1:45", "8:30:00", "2020-06-19", "2021-06-23"),
("S2006-112 ", "E4470", "8:05", "8:30:00", "2020-06-19", "2021-06-23"),
("S2006-112 ", "E0392", "6:35", "8:30:00", "2020-06-19", "2021-06-23"),
("S2006-113 ", "E7291", "3:30", "8:30:00", "2020-06-19", "2021-06-21"),
("S2006-113 ", "E4470", "3:55", "8:30:00", "2020-06-19", "2021-06-21"),
("S2006-114 ", "E7291", "3:15", "16:45:00", "2020-06-20", "2021-06-21"),
("S2006-114 ", "E4470", "3:20", "16:45:00", "2020-06-20", "2021-06-21"),
("S2006-114 ", "E1037", "2:15", "16:45:00", "2020-06-20", "2021-06-21"),
("S2006-115 ", "E9274", "5:35", "8:30:00", "2020-06-20", NULL),
("S2006-115 ", "E1037", "5:35", "8:30:00", "2020-06-20", NULL),
("S2006-116 ", "E2045", "3:45", "12:30:00", "2020-06-20", "2021-06-22"),
("S2006-116 ", "E1037", "4:15", "12:30:00", "2020-06-20", "2021-06-22"),
("S2006-117 ", "E7291", "1:15", "8:15:00", "2020-06-20", "2021-06-20"),
("S2006-117 ", "E4470", "2:35", "8:15:00", "2020-06-20", "2021-06-20"),
("S2006-118 ", "E9274", "3:20", "8:30:00", "2020-06-22", "2021-06-24"),
("S2006-118 ", "E0392", "0:50", "8:30:00", "2020-06-22", "2021-06-24"),
("S2006-119 ", "E9274", "2:35", "8:30:00", "2020-06-22", "2021-06-21"),
("S2006-119 ", "E1037", "4:40", "8:30:00", "2020-06-22", "2021-06-21"),
("S2006-120 ", "E2648", "3:30", "10:30:00", "2020-06-22", "2021-06-22"),
("S2006-120 ", "E4470", "2:50", "10:30:00", "2020-06-22", "2021-06-22"),
("S2006-121 ", "E2045", NULL, "8:30:00", "2020-06-23", "2021-06-25"),
("S2006-122 ", "E7291", NULL, "9:00:00", "2020-06-23", "2021-06-25"),
("S2006-123 ", "E2648", NULL, "16:15:00", "2020-06-23", "2021-06-23"),
("S2006-124 ", "E9274", NULL, "8:30:00", "2020-06-23", "2021-06-24"),
("S2006-125 ", "E2648", NULL, "12:15:00", "2020-06-24", NULL),
("S2006-126 ", NULL, NULL, "8:15:00", "2020-06-24", NULL),
("S2006-127 ", "E7291", NULL, "8:30:00", "2020-06-24", "2021-06-24"),
("S2006-128 ", NULL, NULL, "8:00:00", "2020-06-24", "2020-12-09"),
("S2006-129 ", "E2045", NULL, "14:30:00", "2020-06-24", "2020-06-25"),
("S2006-130 ", "E9274", NULL, "8:00:00", "2020-06-24", "2020-06-13"),
("S2006-131 ", "E2648", NULL, "7:45:00", "2020-06-25", "2020-06-30"),
("S2006-132 ", NULL, NULL, "8:15:00", "2020-06-25", NULL),
("S2006-133 ", "E7291", NULL, "16:30:00", "2020-06-25", "2021-06-25"),
("S2006-134 ", NULL, NULL, "8:30:00", "2020-06-25", "2021-06-20"),
("S2006-135 ", NULL, NULL, "14:30:00", "2020-06-25", "2021-06-21");

DELIMITER !!
CREATE TRIGGER add_next_service
BEFORE INSERT ON time_table
FOR EACH ROW
BEGIN
	IF NEW.next_service IS NULL THEN
    SET NEW.next_service=DATE_ADD(NEW.dropoff_date, INTERVAL 1 YEAR);
    END IF;
END !!
DELIMITER ;