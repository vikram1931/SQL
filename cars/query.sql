/* select * from  cars;*/

/*select brand,model,price from cars;*/

/*..................Filtering results  where clause*/


/*select brand,model,color,price from cars where color ='black';*/




--select brand, model, year, price from cars where year != 1965;


--select brand, model, price, color from cars where color != 'yellow'

-- .....................NOT and LIKE

-- wild cards 
--1) % any number of any character
/* 
e.g.  '%green%' matches:
-'light green'
-'greenish-yellow'
-'dark green'
*/
--2)_ one of any character
/* 
e.g.'_-Type' matches:

'x-Type'
'S-Type'
'E-Type'

*/

--select brand,model,color , year from cars where color like '%green%'

--select brand,model, color , year from cars where color not like '%green%'

--select brand,model,color, year from cars where  model like 'DB_'


/* AND operator ................................*/

--select brand,model,color,year from cars where color not like  '%green%' and model like 'DB_' and year > 1964

--select brand,model,year,condition,price from cars where condition >=3 and year <1970


/*  BETWEEN operator ...............*/



--select brand,model,year, price from cars where year between 1980 and 1989

--select brand,model, condition,color,price from cars where price between 20000 and 60000 and condition between 1 and 3 and color like '%red%'



/* OR operator ...................*/


--select brand, model, condition, price from cars where price < 250000 or brand ='Porsche';

-- always seperate OR and AND  , group them seperately,  is instead of = 

--select brand, model,color, year, price from cars where (color like '%red%' or year between 1960 and 1969) and sold is false;

/* IN operator ,............................... */



--select brand, model, price, sold from cars where brand in ('Ford', 'Chevrolet','Ferari') and sold is false;

--select brand, model, condition, year from cars where year in (1961,1963,1965,1967,1969) and condition >=3 and sold is false


--select brand, model, price, sold from cars  where(brand not in ('Ford','Triumph','Chevrolet',Dodge) or price <50000) and sold is false


-- .....................challenges

--select brand,model, color from cars where color ='red' and brand not in('Ferrari') and sold =false 

--select brand,model,color from cars where color not in ('red','blue','white') and brand not in ("Aston Martin",'Bentley',"Jaguar") and sold is false

/*select brand,model,year, sold from cars where sold is false and ((brand ='Dodge' and year between 1960 and 1969) or 
 (brand in ('Ford','Triumph') and year between 1970 and 1979 ) ) */

 -- order and aggregates

 --order by alphabetical order and reverse order by desc (descending order)

 --select brand,model from cars order by brand desc;

 --...............sort by year in desc order

-- select brand,model, year from cars order by brand desc, year;

--select brand, model, condition, price from cars order by condition desc, price asc

--select brand,model, condition, price from cars where sold is false and condition != 5 order by condition desc, price;


--- LIMIT........................................


  
--select brand, model, year,price from cars order by price desc limit  1;

/*
	Select the brand, model, color and price from cars
		where the color is a shade of 'red'
		and sold is false
		order by price
		limit the results to 5
*/


--select brand,model, color, price from cars where color like '%red%' and sold is false order by price limit 5;


--......................COUNT and SUM


/* count the number of cars where sold is true*/

/*SELECT COUNT(*) as total_sold FROM cars
	WHERE sold IS TRUE;*/

    /* sum the price of cars where sold is true 
    use the alias total_earnings in your output*/


   -- select sum(price) as total_earnings from cars where sold is true


   --..........................MAX,MIN,AVG

   /*  select the max retail price where sold is true use most_expensive as an alias*/

   --select max(price) as most_expensive from cars where sold is true;

--select floor(avg(price)) as average_price from cars where brand ='Bentley';

--select floor(min(price))  as min_price from cars where brand='Bentley'


--select ceil(avg(price)) as avg, min(price), max(price) from cars where sold is true


-----GROUP BY........................................................


-- select brand, count(brand) as brand_count from cars group by brand;

--select condition, count(condition) as condition_count from cars group by condition


/*
	Select:
		* the brand
		* a count of the brand
		* and an average of the price for each brand
		* round the average down to the nearest number
		* alias the average as 'AVG' in your output
	From cars where
		the car has not been sold
	Group the table by brand.
*/

--select brand, count(brand),floor(avg(price)) as AVG from cars where  sold is false group by brand


--...........................................HAVING............
/*
select brand, count(brand), floor(avg(price)) as AVG 
from cars 
where sold is false
group by brand
having count(brand) > 1

*/

/*
	Select:
		* year
		* a count of cars from that year, aliased as car_count
		* the maximum price
		* the minimum price
	from the table cars
		where the car has been sold
	group by year
		only show years where more than one car has been sold from that year
	order the result by car_count
*/

/*
select year, count(cars) as car_count, max(price), min(price)
from cars
 where sold = true
 group by year
 having count(*) >1
 order by car_count asc
 */

 -- ................................challenges ..................


 /*
	Select brand, model, and year from cars
		only show the oldest 5 cars in the database
		show cars which haven't been sold
*/

/*
select brand, model, year 
from cars 
order by year asc
limit 5
*/


/*
	Select color and count how many cars have each color
		find cars which have not been sold
		order by count in descending order
		only show results where the count is greater than 2
*/
/*
select color, count(color)
from cars
where sold = false
group by color
having count(color) >2
order by count(color) desc 


Note:  
Many databases (such as PostgreSQL) process the HAVING clause before the SELECT list aliases are available. 
Therefore count_color does not exist yet when HAVING is evaluated.

Use the aggregate expression directly:   without using alias

*/

-- Manipulating data----------------------------------------------------------------------

/* These operations are known as Data manipulation language(DML) or CRUD commands

CRUD stands for create, read, update, delete

challenge:--------------------------------------------

Retro rides have acquired two new cars this week:
		1. A Ford Escort RS2000 from 1978 in blue
				the car is from 1978, a 4/5 condition
				the car has not been sold and is listed at $39,000
		2. A 1977 Aston Martin V8 Vantage in dark green
				The car is in perfect condition
				and is listed for sale at $145,000



*/

/*insert into cars(brand,model,year,price,color, condition,sold) 
 values ('Ford','Escort RS2000',1978,39000,'blue',4,false) returning *;
*/

--select * from cars where model = 'Escort RS2000'

-- inserting multiple data values at a single time
/*
insert into cars(brand, model,year,price,color,condition,sold)
values('Ford','Escort RS1999',1979,39000,'black',4,false),('Aston Martin','V8 vantage',1977,145000,'dark green',5, false)
*/

/*   UPDATE -------------------------------------------------------
set the sold column to true for the Ford Escort RS2000

*/
/*
update cars set 
sold = true 
where brand ='Ford'
and model ='Escort RS2000'
*/

/* udpate the record for the Aston Martin DB4 with ID 14 set the condition to 5 and the price to 465000

*/
/*
update cars set
condition = 5, price =465000
where id = 14


*/
/* set the condition to 1 and the price to 10000$ where the car's brand is Porsche and sold is false */
/*
update cars set 
condition =1, price = 10000
where brand ='Porsche' and sold is false
 */

-- DELETE--------------------------
/*
delete from cars where condition = 0
*/

--select * from cars
/*
delete from cars where sold is true
*/

select * from cars;