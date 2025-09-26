--Find all information regarding individuals who were contacted via the organic and adwords channel and started their account at any point in 2016, sorted from newest to oldest
select * from web_events
where channel in ('organic ','adwords')
and occurred_at >='2016-01-01'
and occurred_at <='2017-01-01'
order by occurred_at desc;

--companies whose name do not start with c and end with s
select *from accounts
where name not like 'A%'
and name not like 'c%';
--Fetch a list of orders where the standard_qty is zero and either the gloss_qty or poster_qty is over 1000.
SELECT *
FROM orders
WHERE standard_qty = 0
  AND (gloss_qty > 1000 OR poster_qty > 1000);


 -- Retrieve all the accounts whose primary point of contact has a name that starts with ‘T’ or ‘E’. The result should be ordered alphabetically. 
select *
from accounts
where primary_poc like 'T%' 
or primary_poc like 'E%'
ORDER BY primary_poc ASC;

--Retrieve the total number of unique sales reps and unique accounts.
select distinct name,sales_rep_id
from accounts;

-- Fetch the website and primary point of contact for these accounts :  Walmart, Target, and Nordstrom.
select website, primary_poc
from accounts
where name in ('Walmart', 'Target','Nordstrom');



  