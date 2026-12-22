alter table sold_cars
alter column seller
drop not null


update  sold_cars set seller = null
where seller = 5

