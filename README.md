# WAJHA - Saudi Tourism Database

A database project for the course ITEC 211 (Database Concepts and Design).
It is a tourism system for four Saudi cities: Riyadh, Jeddah, Jazan and AlUla.
The project has a MySQL database and a simple web page connected to the same idea.

Live page: https://illusionk501.github.io/wajha/

## Files

- `wajha_code.sql`: the full database (tables, data, queries and a view). Written for MySQL.
- `index.html`: the web page. Open it in any browser, no server is needed.

## Database

8 main tables: users, cities, flights, attractions, events, hotels, dining_places, menu_items.
2 extra tables for saving trips: bookings and trip_items.
The tables are connected with primary keys and foreign keys.

Queries in the file:
1. Total cost of a trip (JOIN, SUM, COALESCE)
2. Filter flights and hotels by city and budget (WHERE, ORDER BY)
3. City statistics: average hotel price, cheapest flight, top rating (GROUP BY, HAVING)
4. A view called `vw_city_tourism_summary` with a ready summary for each city

## How to run the database

1. Open MySQL Workbench.
2. File > Open SQL Script and choose `wajha_code.sql`.
3. Click the lightning button (Execute).
4. The database `wajha` will be created with all the data.

MySQL 8.0.16 or newer is needed because of the CHECK constraints.

## Web page

- Search by city and budget
- Cheapest flights and hotels
- Details for each city: flights, attractions, events, hotels, restaurants and menus
- Trip planner that calculates the total cost in SAR

## Notes

- The prices and dates are sample data for the course, not real flights.
- Photos are from Unsplash.
