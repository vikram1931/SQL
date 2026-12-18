-- 1. Add the column (initially nullable)
ALTER TABLE cars
ADD COLUMN dealership_id INTEGER;

-- 2. Insert data to backfill the dealership_id column
UPDATE cars SET dealership_id =1
WHERE dealership_id IS NULL;

-- 3. Add the NOT NULL constraint

ALTER TABLE cars 
ALTER COLUMN dealership_id SET NOT NULL;


-- 4. Add the foreign key constraint

ALTER TABLE cars

ADD CONSTRAINT dealership_fk FOREIGN KEY (dealership_id)

REFERENCES dealerships(id);


-- check to see if you get error by adding null to its column
/*
INSERT INTO cars(brand,model,year,price,color,condition,sold,dealership_id)
VALUES
('Volkswagen', 'Beetle', 1967, 30000, 'Black', 5, FALSE, NULL);
*/

-- we have only 4 records in dealership table, lets try to add dealership_id to 5 and check if it throws error

-- here we violated the foreign key constraint
/*INSERT INTO cars (brand,model,year, price,color,condition,sold,dealership_id)
VALUES
('Vod', 'Beed', 1967, 30000, 'Black', 5, FALSE, 2);

*/

ALTER TABLE cars 
ALTER COLUMN brand SET NOT NULL,
ALTER COLUMN model SET NOT NULL,
ALTER COLUMN year SET NOT NULL,
ALTER COLUMN price SET NOT NULL,
ALTER COLUMN color SET NOT NULL,
ALTER COLUMN condition SET NOT NULL,
ALTER COLUMN sold SET NOT NULL;


INSERT INTO cars (brand,model,year,price,color,condition,sold,dealership_id) VALUES
('one','ratwom',1967,5000,'green',5,FALSE,4);