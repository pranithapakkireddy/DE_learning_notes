--Leetcode problems
--1) Find the IDs of products that are both low-fat and recyclable.
select product_id from products 
where low_fats='Y' and recyclable='Y';

--2)Find the names of customers who were not referred by anyone or were referred by a customer other than customer ID 2.
select name from Customer
where referee_id <>2 or referee_id is null;

--3) Find the IDs of authors who viewed at least one of their own articles, sorted in ascending order.
select distinct author_id as id from views where author_id=viewer_id
order by id ;

--4) Find the name, population, and area of countries with an area of at least 3,000,000 km² or a population of at least 25,000,000.
select name,population,area
from world
where area>=3000000 or population>=25000000;

--5) Find the IDs of tweets whose content length exceeds 15 characters.
select tweet_id from tweets where length(content)>15;

--Own database
--Write a SQL Server query that shows, for every flight, FlightNumber, aircraft name, capacity, 
--number of bookings, and seats left (capacity minus bookings). 
--Flights with no bookings must still appear with 0 bookings. Sort by bookings (highest first), then FlightNumber. 
--Tables: Flight(FlightID PK, FlightNumber, SourceCity, DestinationCity, DepartureTime, Air_id FK); Aerocraft(Air_id PK, Air_name, capacity);
--Booking(BookingID PK, PassengerID FK, FlightID FK, BookingDate, SeatNumber).

select f.flightnumber,a.airname,a.capacity,count(b.bookingid) as total_bookings,a.capacity - count(b.bookingid) as seats_left 
from flight f join aircraft a on f.air_id=a.air_id left join booking b on f.flightid =b.flightid 
group by f.flightnumber,a.air_name,a.capacity
order by total_bookings desc,f.flightnumber asc;

