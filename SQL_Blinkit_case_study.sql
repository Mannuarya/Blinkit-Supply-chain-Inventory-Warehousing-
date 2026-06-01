use [ blinkitdb]
select * from BlinkIT_data;

select count(*) from blinkit_data

select DISTINCT(item_Fat_content) from blinkit_data

update blinkit_data 
set item_fat_content =
case 
when item_fat_content in ('low fat','LF') then 'Low Fat'
when item_fat_content = 'reg' then 'Regular'
else item_fat_content
end

select sum(sales) as total_sales from blinkit_data

select cast(sum(sales)/1000000 as Decimal(10,2)) as totalsales from blinkit_data

select concat(cast(sum(sales)/1000000 as Decimal(10,2)),'M') as totalsales_in_Millions from blinkit_data

select cast(avg(sales) as decimal(10,1)) as avg_sales from blinkit_data

select count(*) as No_of_items from blinkit_data

select cast(sum(sales)/1000000 as Decimal(10,2)) as TotalSales_RegularFatItem from blinkit_data
where item_fat_content = 'Regular'

select cast(sum(sales)/1000000 as Decimal(10,2)) as TotalSales_Low_FatItem from blinkit_data
where item_fat_content = 'Low Fat'

select cast(sum(sales)/1000000 as decimal(10,2)) as totalSales_by_OutletYear from blinkit_data
where Outlet_Establishment_Year=2022

select cast(avg(sales) as decimal(10,1)) as avg_sales_by_outlet_year from blinkit_data
where Outlet_Establishment_Year = 2022

select count(*) as NoOf_itemsBY_outlet_year from blinkit_data
where Outlet_Establishment_Year = 2022

select cast(avg(Rating) as decimal(10,2)) as avg_rating from blinkit_data
where Outlet_Establishment_Year = 2014

select Item_Fat_content, 
	cast(sum(sales) as decimal(10,2)) as totalsales,
	cast(avg(sales) as decimal(10,2)) as avgsales,
	count(*) as No_of_items,
	cast(avg(Rating) as decimal(10,2)) as avgRating
from blinkit_data
where Outlet_Establishment_Year = 2022
group by Item_Fat_Content
order by totalsales desc

select item_fat_content, cast(sum(sales) as decimal(10,2)) as totalSales
from blinkit_data
where item_fat_content = 'Regular'
group by item_fat_content
order by totalSales desc

select item_fat_content, 
		concat(cast(sum(sales)/1000 as decimal(10,2)),' K') as totalsales_Thousand,
		cast(avg(sales) as decimal(10,2)) as avgsales,
		count(*) as no_of_items,
		cast(avg(Rating) as decimal(10,2)) as no_of_ratings
from blinkit_data
group by item_fat_content
order by totalsales_Thousand desc

select item_type, 
		cast(sum(sales) as decimal(10,2)) as totalsales,
		cast(avg(sales) as decimal(10,2)) as avgsales,
		count(*) as no_of_items,
		cast(avg(Rating) as decimal(10,2)) as no_of_ratings
from blinkit_data
group by item_type
order by totalsales desc
offset 0 rows
fetch next 5 rows only


select top(5) item_type, 
		cast(sum(sales) as decimal(10,2)) as totalsales,
		cast(avg(sales) as decimal(10,2)) as avgsales,
		count(*) as no_of_items,
		cast(avg(Rating) as decimal(10,2)) as no_of_ratings
from blinkit_data
group by item_type
order by totalsales desc


select top(5) item_type, 
		cast(sum(sales) as decimal(10,2)) as totalsales,
		cast(avg(sales) as decimal(10,2)) as avgsales,
		count(*) as no_of_items,
		cast(avg(Rating) as decimal(10,2)) as no_of_ratings
from blinkit_data
group by item_type
order by totalsales desc


select top(5) item_type, 
		cast(sum(sales) as decimal(10,2)) as totalsales,
		cast(avg(sales) as decimal(10,2)) as avgsales,
		count(*) as no_of_items,
		cast(avg(Rating) as decimal(10,2)) as no_of_ratings
from blinkit_data
group by item_type
order by totalsales asc



select Outlet_location_type,
		isnull([Low Fat],0) as Low_Fat,
		isnull(Regular,0) as Regular
from 
(
select outlet_location_type, item_fat_content,
	cast(sum(sales) as decimal(10,2)) as totalsales
from blinkit_data
group by outlet_location_type, item_fat_content
) as source_table
pivot
(
	sum(totalsales)
	for item_fat_content in ([Low Fat], Regular)
) as pivot_table
order by outlet_location_type;



select outlet_establishment_year,
	cast(sum(sales) as decimal(10,2)) as totalsales
from blinkit_data
group by outlet_establishment_year
order by totalsales asc


select outlet_establishment_year,
	cast(sum(sales) as decimal(10,2)) as totalsales,
	cast(avg(sales) as decimal(10,1)) as avgsales,
	count(*) as noofitems,
	cast(avg(rating) as decimal(10,2)) as avgrating
from blinkit_data
group by outlet_establishment_year
order by totalsales desc


select count(*) from blinkit_data where outlet_establishment_year = 2018


select outlet_size,
	cast(sum(sales) as decimal(10,2)) as totalsales,
	concat(cast(sum(sales) * 100.0 / sum(sum(sales)) over() as decimal(10,2)),' %') as percentage_sales
from blinkit_data
group by outlet_size
order by totalsales desc

select * from blinkit_data

select outlet_location_type, outlet_establishment_year,
	cast(sum(sales) as decimal(10,2)) as totalsales,
	concat(cast(sum(sales) * 100.0 / sum(sum(sales)) over() as decimal(10,2)),' %') as percentage_sales,
	cast(avg(sales) as decimal(10,2)) as avgsales,
	count(*) as noofitems,
	cast(avg(rating) as decimal(10,2)) as avgrating
from blinkit_data
where outlet_establishment_year = 2018
group by outlet_location_type, Outlet_Establishment_Year
order by totalsales desc

select distinct(outlet_establishment_year) from blinkit_data
order by outlet_establishment_year asc


select outlet_type,
	cast(sum(sales) as decimal(10,2)) as totalsales,
	concat(cast(sum(sales) * 100.0 / sum(sum(sales)) over() as decimal(10,2)),' %') as percentage_sales,
	cast(avg(sales) as decimal(10,2)) as avgsales,
	count(*) as noofitems,
	cast(avg(rating) as decimal(10,2)) as avgrating
from blinkit_data
group by outlet_type 
order by totalsales desc
