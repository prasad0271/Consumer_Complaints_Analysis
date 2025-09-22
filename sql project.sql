create database Consumer;
select * from cleaned_consumer_complaints;

alter table cleaned_consumer_complaints
add column `Complaint_YEAR` int;

alter table cleaned_consumer_complaints
drop column Mortage_issues;

update cleaned_consumer_complaints
set `complaint_year` = year(`Date submitted`);

select distinct(product) from cleaned_consumer_complaints;

alter table cleaned_consumer_complaints 
add column
`Mortage_issues` text;

# 1. total number of complaints
select count(distinct(`Complaint ID`)) from cleaned_consumer_complaints;

# 2. Statewise complaint count
select State, count(*) as 'state wise complaint count'
from cleaned_consumer_complaints
group by State 
order by count(*) desc limit 10;

# 3. Most common product that receive complaints
select Product, count(*) as count  
from cleaned_consumer_complaints
group by Product 
order by count(*) desc ;

# 7. Top 5 complaint issue
select issue, count(*) as count
 from cleaned_consumer_complaints
group by issue  
order by count(*) desc limit 5 ;

# 4. Sub-products with the most complaints

select `Sub-product`, 
count(*) as count 
from cleaned_consumer_complaints
group by `Sub-Product` 
order by count(*) desc ;

# 5. company Response to Client 

select `Company response to consumer`,
count(*) as 'count'
from cleaned_consumer_complaints
group by `Company response to consumer` 
order by count(*) desc;


# 6. Complaints submmites via 

select `Submitted via`, 
count(distinct(`Complaint ID`)) 
from cleaned_consumer_complaints
group by `Submitted via` 
order by count(distinct(`Complaint ID`)) 
desc ;


# 7. Top 5 complaint issues
select `Issue`, count(*) as count 
from cleaned_consumer_complaints
group by `Issue`
 order by count(*) desc ;
 
 # 8. Which issue types are most common?
 
select `Issue`, 
count(*) as count 
from cleaned_consumer_complaints
group by `Issue`
 order by count(*) desc ;

# 9. Average time between submission and response
SELECT AVG(Day, datediff(`Date received`) 
,(`Date submitted`)) AS avg_days_diff
FROM cleaned_consumer_complaints;


#  10. Complaints with sub-issues indicating fraud

SELECT * FROM
cleaned_consumer_complaints
WHERE LOWER(`Sub-issue`)
 like '%fraud%';


#  11. Which states report the most financial fraud-related complaints?

select `State`, count(*) as ' satate wise fraud count' 
from cleaned_consumer_complaints
where `Sub-issue` 
like '%Fraud%' or Issue 
like '%fraud%'
group by `State` 
order by  count(*)  desc; 

# 12. Fraud Related complaint count
SELECT State, COUNT(*) AS fraud_complaints
FROM cleaned_consumer_complaints
WHERE LOWER(`Sub-issue`) LIKE '%fraud%' OR LOWER(`Issue`) LIKE '%fraud%'
GROUP BY State
ORDER BY fraud_complaints DESC;

# 13. Top 5 complaint issue
select issue, count(*) as count from cleaned_consumer_complaints
group by issue  order by count(*) desc limit 5;


#14. Top 5 states with the credit card complaints VS Credit Card complaints

SELECT 
State,
  COUNT(*) AS total_state_complaints,
  SUM(CASE WHEN LOWER(Product)
LIKE '%credit card%' THEN 1 ELSE 0 END) 
AS credit_card_complaints
FROM cleaned_consumer_complaints
GROUP BY State
ORDER BY  credit_card_complaints DESC
LIMIT 5;

#15. Most frequent combination of Issue and Sub-issue
SELECT Issue, `Sub-issue`, COUNT(*) AS count
FROM cleaned_consumer_complaints
GROUP BY Issue, `Sub-issue`
ORDER BY count DESC
LIMIT 10;

# 16. Submission channel effectiveness (timely vs non-timely)
SELECT `Submitted via`,
COUNT(*) AS total,
SUM(CASE WHEN `Timely response?` = 'Yes' THEN 1 ELSE 0 END)
 AS timely,
SUM(CASE
WHEN `Timely response?` = 'No' 
THEN 1 ELSE 0 END) AS late,
ROUND(100.0 * SUM(CASE
WHEN `Timely response?` = 'Yes'
 THEN 1 ELSE 0 END) / 
 COUNT(*),2) AS timely_percent
FROM cleaned_consumer_complaints
GROUP BY `Submitted via`
ORDER BY timely_percent ASC;

# 17. total complaints which Are resolved with explaination
SELECT 
    Issue,
    COUNT(*) AS total,
    SUM(CASE
        WHEN `Company response to consumer` = 'Closed with explanation' THEN 1
        ELSE 0
    END) AS explanation_count,
    ROUND(100.0 * SUM(CASE
                WHEN `Company response to consumer` = 'Closed with explanation' THEN 1
                ELSE 0
            END) / COUNT(*),
            2) AS explanation_percent
FROM
    cleaned_consumer_complaints
GROUP BY Issue
ORDER BY explanation_percent DESC
LIMIT 10;



# 18. total complaints which Are not resolved & close with reason
SELECT 
  Issue,
  COUNT(*) AS total,
  SUM(CASE WHEN `Company response to consumer` = 'Closed with monetary relief' 
  THEN 1 ELSE 0 END) 
  AS explanation_count,
  ROUND(100.0 * SUM(CASE WHEN `Company response to consumer` = 'Closed with monetary relief' 
  THEN 1 ELSE 0 END) 
  / COUNT(*), 2) AS explanation_percent
FROM cleaned_consumer_complaints
GROUP BY Issue
ORDER BY explanation_percent DESC
LIMIT 10;

#19. count of diff diff issue for cross checking
select count(*) from cleaned_consumer_complaints
where Issue ='Fees or interest';

# 20.cross check Answer
select count(*) from cleaned_consumer_complaints
where Issue ='Fees or interest' 
and
`Company response to consumer` = 'Closed with monetary relief' ;

 #21. Year-over-year complaint growth per product
SELECT 
  Product,
  STRFTIME('%Y', `Date submitted`) AS year,
  COUNT(*) AS complaints
FROM cleaned_consumer_complaints
GROUP BY Product, year
ORDER BY Product, year;

# 22. Date Wise complaint count
select `date received`, count(*) as total_complaints from cleaned_consumer_complaints
group by `date received`
order by total_complaints desc;




# 23. percentage of complaints received untimely response

SELECT 
    COUNT(*) AS total,
    SUM(CASE WHEN `Timely response?` = 'Yes'
    THEN 1 ELSE 0 END) AS timely,
    SUM(CASE WHEN `Timely response?` = 'No'
    THEN 1 ELSE 0 END) AS late,
    ROUND(100.0 * SUM(
    CASE
	WHEN `Timely response?` = 'Yes'
    THEN 1 ELSE 0 END) / 
    COUNT(*),2) AS timely_percent
FROM
    cleaned_consumer_complaints
ORDER BY timely_percent ASC;



#24. YearWise complaints
select Complaint_YEAR, count(*) as complaint_count
 from cleaned_consumer_complaints
group by Complaint_YEAR 
order by complaint_count desc;


# 25. Top 5 complaint issue
select issue, count(*) as count from cleaned_consumer_complaints
group by issue  order by count(*) desc limit 5;














































/*
# 13. What is the average response time for each product type?
select Product, Avg(datediff(day,(`Date submitted`, `Date received`))) as AVG_RESPONSE_TIME
from cleaned_consumer_complaints group by Product
order by AVG_RESPONSE_TIME Desc;
*/









Describe cleaned_consumer_complaints;

update cleaned_consumer_complaints
set `Date Submitted`= str_to_date(`Date submitted`, '%d-%m-%Y');

update cleaned_consumer_complaints
set `Date Received`= str_to_date(`Date Received`, '%d-%m-%Y');

update cleaned_consumer_complaints
set `Complaint_year` = year(`Date submitted`);

set sql_safe_updates= 0;

alter table cleaned_consumer_complaints
modify `Date submitted` Date;
 
 
alter table cleaned_consumer_complaints
modify `Date Received` Date;
 
select * from  cleaned_consumer_complaints ;





SELECT AVG(DATEDIFF(`date received`, `date submitted`)) AS Avg_Delay_Days
FROM cleaned_consumer_complaints;
