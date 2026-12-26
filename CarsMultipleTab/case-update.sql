/*
	Update the price of Aston Martin brand cars:
		* If the car is a DB5, increase the price by 15%
		* If the model is 'DB' followed by another single character, increase by 10%
		* Increase others by 5%
	Only update unsold cars
*/
/*

update cars 

set price = price * case 

when model = 'DB5' then 1.15

when model like 'DB_' then 1.1

else 1.05

end 

where sold is false 

and brand ='Aston Martin';

*/


-- cars in chicago are selling really well - in detroit , not so much...

/*
	Alter the price of cars:
		* For cars in Chicago, increase the price by 20%
		* For cars in Detroit, decrease the price by 20%
		* Any other car should keep the same price
	Only update unsold cars
	
	Hint: you can use dealership_id in your update without a JOIN
*/

update cars 

set price = price * case 

when dealership_id = 1 then 1.20

when dealership_id = 3 then  0.80 

else 1.00

end 

where sold is false 