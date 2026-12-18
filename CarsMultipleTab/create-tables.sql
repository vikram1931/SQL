 /*
 
 Create the cars table with the following columns:
  * id - SERIAL PRIMARY KEY
  * brand - TEXT
  * model - TEXT
  * year - INTEGER
  * price INTEGER,
  * color TEXT,
  * condition INTEGER,
  * sold BOOLEAN
 
 */
 
 CREATE TABLE IF NOT EXISTS cars (
    id SERIAL PRIMARY KEY,
    brand TEXT,
    model TEXT,
    year INTEGER,
    price INTEGER,
    color TEXT,
    condition INTEGER,
    sold BOOLEAN
  );


CREATE TABLE IF NOT EXISTS dealerships(
  id SERIAL PRIMARY KEY,
  city TEXT NOT NULL,
  state CHAR(2) NOT NULL,
  established DATE NOT NULL
);


CREATE TABLE IF NOT EXISTS STAFF(
  id PRIMARY KEY,
  dealership_id INTEGER NOT NULL REFERENCES DEALERSHIPS(ID),
  name TEXT NOT NULL,
  role TEXT NOT NULL
)

CREATE TABLE IF NOT EXISTS SOLD_CARS(
  id SERIAL PRIMARY KEY NOT NULL,
  cars_id INTEGER NOT NULL REFERENCES cars(id),
  seller INTEGER NOT NULL REFERENCES staff(id),
  sold_date DATE NOT NULL,
  sold_price INTEGER NOT NULL
)