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
/*
select d.city, floor(avg(c.price)) as average_car_price 

from dealerships d

inner join 

cars c on d.id = c.dealership_id

group by 

d.city, d.state;

*/

 /*
	Select the name and role, alongside a total_sales:
		this is the sum of sales by a member of staff
	
	Use staff as your left table and sold_cars as your right table
	
	Include a where clause to select only staff with the role 'Salesperson'
	
	Group by staff name and role
	Order by the total_sales from high to low
*/

--select * from sold_cars;


/*select s.name,s.role, sum(sc.sold_price) as total_sales
 from staff s

left join sold_cars sc
on s.id =seller

where s.role = 'Salesperson'

group by s.name, s.role 

order by total_sales desc; */

/*
select s.name,s.role, sum(sc.sold_price) as total_sales
 from sold_cars sc

left join staff s
on sc.id =s.id 

where s.role = 'SalesPerson'

group by s.name, s.role 

order by total_sales desc; */



-- how many unsold cars in each dealership
/*
select city,state, count(*) as car_count from cars c

right join dealerships d 

on c.dealership_id = d.id 

where c.sold = false 

group by d.city,d.state 

order by car_count;

*/


-- can you get me a list of sold cars with the seller's name,city and the date of the sale?

/*
	List:
		- the brand and model of cars
		- include the name of the seller,
		- the city they work in
		- the date of the sale
	
	Format the sold_date as DD-MM-YYYY using TO_CHAR()
	
	Use sold_cars as the left table and join other tables
		show sold_cars when we have no record of the seller
*/

/*
SELECT
	C.brand,
	C.model,
	S.name AS seller_name,
	D.city,
	TO_CHAR(SC.sold_date, 'DD-MM-YYYY') AS date_of_sale
FROM sold_cars SC
	INNER JOIN cars C ON SC.cars_id = C.id
	LEFT JOIN staff S ON SC.seller = S.id
	LEFT JOIN dealerships D ON S.dealership_id = D.id;

    */


/*
	Select the name, role and city from sold_cars
	
	Join with the staff and dealerships tables
		use appropriate joins to show staff who have no dealership_id
		
	Include a where clause to find
		- null values in sold_cars
		- staff who have the role 'Salesperson'
*/
/*
SELECT
	S.name,
	S.role,
	D.city
FROM sold_cars SC
	FULL JOIN staff S ON SC.seller = S.id
	LEFT JOIN dealerships D ON S.dealership_id = D.id
WHERE SC.id IS NULL
	AND S.role = 'Salesperson';

*/

/*
	Show the city and state of dealerships
		with a count of the cars sold
		aliased as cars_sold
		
	Select from sold_cars
		join with the relevant tables
		
	Include dealerships which have no sold cars
	
	Order the count in descending order
		
	Hint: you may need to join using a table not included in our columns
*/
/*

select d.city,d.state, count(c.price) as cars_sold from  sold_cars sc

full join dealerships d on d.dealership_id = c.id

order by desc


*/
/*
select d.city,d.state, count(sc.id) as cars_sold from  sold_cars sc

left join cars c on c.id = sc.cars_id

right join dealerships d on d.id = c.dealership_id

group by d.city,d.state

order by cars_sold desc
*/
/*
SELECT
    D.city,
    D.state,
    COUNT(SC.id) AS cars_sold
FROM dealerships D
LEFT JOIN staff S
    ON D.id = S.dealership_id
LEFT JOIN sold_cars SC
    ON S.id = SC.seller
GROUP BY D.id, D.city, D.state
ORDER BY cars_sold DESC

*/
/*
SELECT
    D.city,
    S.name
FROM dealerships D
Right JOIN staff S
    ON D.id = S.dealership_id;

    */
/*
    select brand,model,price from cars 

    where price > ANY (

 select sc.sold_price from sold_cars sc 
 join staff s on sc.seller = s.id
 where s.name = 'Frankie Fender'
    ) and sold is false

    */

--   ANY ...........................................................
/*
	Select the brand, model and price where
		* the price is lower than any Ford
		* the brand is Volkswagen
*/

/*
select brand,model,price from cars c 

where price < any(

    select price from cars 

    where brand ='Ford'
) and c.brand ='Volkswagen'

*/

--- has anyone sold a car worth  more than another salesPerson's total sales?

--car id from cars , 
--role from staff

/*
select s.name, sc.sold_price from staff s 

join sold_cars sc on  s.id = sc.seller 

where sc.sold_price > any (

    select sum(sold_price) from sold_cars 

    group by seller
)
*/

-- do we have any cars worth more than a dealership's sales
/* my solution
select c.brand,c.model,c.price from cars c 

where c.price > any (


    select sum(sold_price) from sold_cars 

    join staff s on s.id = sold_cars.seller 

    group by s.dealership_id
)
*/

-- scrimba solution 
/*
SELECT brand, model, price FROM cars 
  WHERE price > ANY (
    SELECT SUM(sold_price) FROM sold_cars
    JOIN staff ON staff.id = sold_cars.seller
      GROUP BY staff.dealership_id
  );
*/

--   ALL ---------------------------------------------------------

/*
	Select brand, model, condition and price from cars
		where the price is less than all cars which are in average condition (3)
*/
/*
select c.brand, c.model, c.condition,c.price from cars c

where c.price < all (

 select price from cars where condition = 3

);

*/


-- "settle a debate- frankie thinks there aren't any cars we have older than a Ford, i'll bet there are "

/*
	Select the brand, model and year from cars
	Where the year is before all cars with a brand of 'Ford'
	Order the results by year
*/
/*
select brand, model,year from cars 

where year < all (

    select year from cars where brand ='Ford'
) 
order by year

*/


-- 'Hey,  i wanna sell something more expensive than we ever have before"

/*
	Select the brand, model, city, and price from cars
		joined with dealerships where cars(dealership_id) matches dealerships(id)
	where the price is greater than the price of all sold cars
	order the results by city
*/
/*
select c.brand,c.model,d.city,c.price from cars c 

join dealerships d on c.dealership_id = d.id 

where c.price > all (

    select sold_price from sold_cars
)
order by d.city

*/

--  Exists clause --------------------------------------------------------------------------



--- which colors have been selling?

/*
select distinct  color from cars where not  exists (

    select 1 from sold_cars where cars_id = cars.id
)
order by color;

*/

-- "iam seeing that cars aren't selling in philly ....."


/*
	Select the city, state and date established of dealerships
		Where there are no existing cars in stock
		
	Format the date in 'YYYY-MM-DD' format using TO_CHAR()
		and alias it as 'est'
*/
/*
select city,state,TO_CHAR(established,'YYYY-MM-DD') as est from dealerships 

where not exists(

    select  1 from cars where cars.dealership_id = dealerships.id
)

*/

-- where can i find the expensive rides ?

/*
	Select the city and state of dealerships
	Where there exists a car priced at more than $50,000
	
	Hint: you'll need to match cars(dealership_id) with dealerships(id)
	and then check for car price in your subquery
*/
/*
select city,state from dealerships 

where exists (

    select 1 from cars.dealership_id = dealership.id and cars.price > 50000
)

*/


-- i heard that someone isn't meeting their sales targets...

/*
	Select the name of salespeople
		(role = 'Salesperson')
	who have not sold a car for more than $45,000
*/

/*
select name from staff

where role ='Salesperson' 

and not exists(

    select 1 from sold_cars sc 
    where sc.seller = s.id and  sc.sold_price > 45000
) and exists (

    select 1 from sold_cars sc where seller = s.id
)

*/

-- CASE in select ................................................................................


-- These numbers dont make sense to me , can you grade the condition?

/*
	Select the brand, model, condition from cars
		Based on the car's condition level, output the following:
			* 'Excellent' when 4 or greater
			* 'Fair' when 3 or greater
			* 'Poor' when 1 or greater
			* 'Wrecked' for all other cases
		Aliased as 'condition label'
	From cars
	Order by the condition in descending order
*/

/*
select brand,model,condition,

case 
 when condition >=4 then 'Excellent'
 when condition >=3 then 'Fair'
 when condition >=1 then 'Poor'

 else 'Wrecked'

 end as condition_label

 from cars 

 order by condition desc;

*/

--- who has been meeting their sales targets?


/*
	Rodney is assigning bonuses for his staff on the following terms:
		- Salespeople who have made more than $100,000 in sales receive $10,000
		- Salespeople who have made more than $75,000 in sales receive $5,000
		- Every other staff member gets a bonus of $1,000
	
	Select from the sold_cars table, joined with staff where
		sold_cars(seller) = staff(id)
	Show all staff, even if they have made no sales
	
	Select:
		* staff(name)
		* staff(role)
		* staff(dealership_id)
		* the sum of the staff member's sales - alias as total_sales
	
	Use CASE to select the correct value, as defined above, aliased as bonus
	
	Use GROUP BY to format the output, and ORDER BY bonus then dealership_id
*/
/*
select s.name,s.role,s.dealership_id , sum(sc.sold_price) as total_sales,  


case 
when sum(sc.sold_price) > 100000 then 10000 

when sum(sc.sold_price) > 75000 then 5000 

else  1000 

end as bonus

from sold_cars sc

right join staff s  on sc.seller = s.id 

group by s.name,s.role, s.dealership_id 

order by bonus, s.dealership_id

*/


-------------------Case in Where ............................................................



-- older cars can be such a pain to fix up- the older the more difficult 

/*
	Select brand, model, condition, year and price from cars
	Only select cars which have not been sold, and:
		* If the year is 1960 or earlier, the condition must be 4 or greater
		* If the year is 1970 or earlier, the condition must be 3 or greater
		* If the year is 1980 or earlier, the condition must be 2 or greater
		* If the year is 1990 or earlier, the condition must be 1 or greater
		* and any other cars (ELSE TRUE)
	Order by year then condition
*/

/*
SELECT brand, model, condition, year, price
	FROM cars
	WHERE
	sold IS FALSE
	AND CASE
		WHEN year <= 1960 THEN condition >= 4
		WHEN year <= 1970 THEN condition >= 3
		WHEN year <= 1980 THEN condition >= 2
		WHEN year <= 1990 THEN condition >= 1
		ELSE TRUE
	END
ORDER BY year, condition;

*/

--   i wont pay as much if i have to fix it up.............................

/*
	Select the brand, model, condition and price from cars
	Only select cars if sold is false, and:
		* The condition is >= 4 then the price is below 100000
		* The condition is >= 3 then the price is below 50000
		* The condition is >= 1 then the price is below 20000
		* and any other cars (ELSE TRUE)
	Order by condition
*/

/*
select brand, model, condition , price 
from cars 
where 

sold is false 

and case 
     when  condition >=4 then price <100000

		 when condition >=3 then price <50000

		 when condition >=1 then price <20000

		 else true 

		 end 

		 order by condition 

         */


 ---------------------Case in update .........................


         -- That new film has everyone buying Aston Martins- Rodney wants us to bump the prices...
-- check for case-update.sql
--select brand,model,price,sold from cars where brand = 'Aston Martin' ordery by id;
/*
SELECT brand, model, city, dealership_id AS d_id, price
	FROM cars
	INNER JOIN dealerships ON dealerships.id = cars.dealership_id
ORDER BY city;

*/
--.............................final 
/*
	Select the city and a count of sales of a dealership
	Categorise the dealership's performance:
		* If the count of sales >= 10 output 'Outperforming'
		* If the count of sales >= 5 output 'Meeting targets'
		* If the count of sales >= 1 output 'Underperforming'
		* Otherwise, output 'No sales'
	
	Order by total sales in descending order
*/
/*

SELECT
  D.city,
  COUNT(sc.id) AS total_sales,
	CASE
		WHEN COUNT(sc.id) >= 10 THEN 'Outperforming'
    WHEN COUNT(sc.id) >= 5 THEN 'Meeting targets'
    WHEN COUNT(sc.id) >= 1 THEN 'Underperforming'
    ELSE 'No sales'
  END AS performance_level
	FROM dealerships D
	LEFT JOIN staff S ON S.dealership_id = D.id
	LEFT JOIN sold_cars sc ON sc.seller = S.id
	GROUP BY D.city
	ORDER BY total_sales;

    */


    -----------------------------------------------------------


    /*
	Group sales into quarters as 'Q1', 'Q2', 'Q3' and 'Q4'
	Output the quarter with the total sales for that quarter
	
	For this challenge, use EXTRACT() to get the Month from sold_date
		e.g. EXTRACT(MONTH FROM sold_date)
	Use this to define the quarter in your CASE statement
*/


SELECT
	CASE
		WHEN EXTRACT(MONTH FROM sold_date) IN (1,2,3) THEN 'Q1'
		WHEN EXTRACT(MONTH FROM sold_date) IN (4,5,6) THEN 'Q2'
    WHEN EXTRACT(MONTH FROM sold_date) IN (7,8,9) THEN 'Q3'
		ELSE 'Q4'
	END AS quarter,
	COUNT(*) AS sold_cars
	FROM sold_cars
	GROUP BY quarter
	ORDER BY quarter;
