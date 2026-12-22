/*
	Select the brand, model, price, sold, sold_price columns
		from sold_cars
	Left join with cars
		matching sold_cars.cars_id to cars.id
*/

/*
SELECT brand, model, price, sold, sold_price 
  FROM sold_cars SC
  RIGHT JOIN cars C ON SC.cars_id = C.id;
  */

/*
  select name,role,city,state from staff s

  right join dealerships d on s.dealership_id = d.id;
*/

/*
select name,role,city,state from staff
full join dealerships on dealership_id = dealerships.id;*/

--select * from staff;

--select * from sold_cars;
--select * from staff;
/*
select name,role,sold_price from staff 

inner join sold_cars on seller = staff.id;

*/

-- list all  salespeople and sold cars
/*
select name,role,sold_price  from staff 

full join sold_cars on seller = staff.id;
*/

-- what's the average price of a car in each dealership?

/*
	Select the city and average car price
	Round that car price to a whole number
	
	Only show dealerships which have cars
	
	Group by dealership city and state
*/

select * from cars;
