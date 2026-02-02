-- Business processes queries
use car_service_db;
-- 1. Add details of a new service booking including the car involved,drop of date and 
-- time, but without specifying the mechanic(s) who will work ON it.
INSERT INTO customer
VALUES ("FG-C204", "Okabe Rintaro", "+441048596001", "madscientist@yahoo.com");
INSERT INTO car
VALUES ("MAD SCIT", "2010-08-03", 104859, "Nissan", "Silvia S14", "FG-C204");
INSERT INTO service
VALUES ("S2006-136", "FG-C204", "Air conditioning not working", "MAD SCIT");
INSERT INTO time_table
VALUES (NULL, "S2006-136", NULL, "2020-06-25", "10:00", NULL);

select * from customer where customer_id='FG-C204';
-- 2. Get the name of any mechanics who have worked ON previous services of a car 
-- involved in a new service booking, together with the number of jobs in which they 
-- are already involved ON the day the car is dropped off. If the number of jobs they
-- are already involved is zero ON the day the car is dropped off, then they should 
-- not be returned in the result.

SELECT emp_name, employee.employee_id, count(service.service_id)
FROM service
INNER JOIN car ON car.customer_id=service.customer_id
INNER JOIN time_table ON time_table.service_id=service.service_id
INNER JOIN employee ON employee.employee_id=time_table.employee_id
WHERE car.registration="LV59 OTP" and dropoff_date="2020-06-17"
GROUP BY employee_id
having count(service.service_id)>0;

-- 3. List the total time spent servicing cars per mechanic over a 24hr period between
-- two given dates.
SELECT emp_name, sec_to_time(sum(time_to_sec(time_spent)))
FROM employee
INNER JOIN time_table ON employee.employee_id=time_table.employee_id
WHERE dropoff_date between "2020-06-17" AND "2020-06-18"
GROUP BY emp_name;

-- 4. List the name and email address of customers who own a car where the date of next
-- service falls between two given dates. The list should include the make and
-- registration of the car and the date of next service.
SELECT cust_name, cust_email, make, car.registration, next_service
FROM customer
INNER JOIN car ON car.customer_id=customer.customer_id
INNER JOIN service ON service.customer_id=car.customer_id
INNER JOIN time_table ON time_table.service_id=service.service_id
WHERE next_service between "2021-06-20" AND "2021-06-23"
group by car.registration, make, next_service;

-- 5. Make a mechanic temporarily unavailable for a period of time (e.g., because of 
-- illness or vacatiON) AND get a list of any services they may be involved in on the 
-- days they are unavailable.
INSERT INTO unavailable(employee_id, start, end, reason)
VALUES ("E0392", "2020-06-20", "2020-06-25", "Hurt my back");

SELECT service_id
from time_table
inner join unavailable on time_table.employee_id=unavailable.employee_id
where dropoff_date between "2020-06-20" and "2020-06-25";
