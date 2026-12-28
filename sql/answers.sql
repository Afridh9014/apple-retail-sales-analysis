USE Apple;
SELECT * FROM stores;
SELECT * FROM category;
SELECT * FROM products;
SELECT * FROM sales;
SELECT * FROM warranty;


ALTER TABLE products
ADD CONSTRAINT fk_dept
FOREIGN KEY (category_id)
REFERENCES category(category_id);

ALTER TABLE sales
ADD CONSTRAINT fk_sales_product
FOREIGN KEY (product_id)
REFERENCES products(product_id);

SELECT MIN(sale_date),MAX(sale_date) FROM sales;

ALTER TABLE warranty
ADD CONSTRAINT fk_sale_id
FOREIGN KEY (sale_id)
REFERENCES sales(sale_id);


ALTER TABLE sales
ADD CONSTRAINT fk_store_id
FOREIGN KEY (store_id)
REFERENCES stores(store_id);

-----------------------EASY------------------------------
/* 1.Find each country and number of stores*/
SELECT country,
       COUNT(store_id) number_of_stores
FROM stores
GROUP BY country
ORDER BY number_of_stores DESC;

/* 2. What is the total number of units sold by each store?*/
 SELECT store_id,
        SUM(quantity) AS number_of_solds
 FROM sales
 GROUP BY store_id
 ORDER BY number_of_solds DESC;

 /* 3. How many sales occurred in December 2023?*/
 WITH dates as (
                 SELECT DATEPART(YEAR,sale_date) year,
                 DATEPART(MONTH,sale_date) month
                  FROM sales
                )
SELECT COUNT(*) sales FROM dates
WHERE year='2023' and month='12';

/* 4. How many stores have never had a warranty claim filed against any of their products?*/
SELECT COUNT(*) AS stores_with_no_claims
FROM (
    SELECT st.store_id
    FROM stores st
    LEFT JOIN sales s ON st.store_id = s.store_id
    LEFT JOIN warranty w ON s.sale_id = w.sale_id
    GROUP BY st.store_id
    HAVING COUNT(w.claim_id) = 0
) t;

/*5. What percentage of warranty claims are marked as "Warranty Void"?*/
SELECT 
     ROUND(SUM(CASE 
         WHEN repair_status='Warranty Void' THEN 1 ELSE 0
         END )*100.0/(SELECT COUNT(*) FROM warranty),2) as percentage
from warranty

/* 6. Which store had the highest total units sold in the last year?*/

SELECT TOP 1 store_id,
             SUM(quantity) total_units
FROM sales
WHERE sale_date BETWEEN '2024-01-01' AND '2024-12-31'
GROUP BY store_id
ORDER BY total_units desc;

/* 7. Count the number of unique products sold in the last year.*/
SELECT COUNT(DISTINCT product_id) AS number_of_products
FROM sales
WHERE sale_date BETWEEN '2024-01-01' AND '2024-12-31';

/* 8.What is the average price of products in each category?*/

SELECT category_id,
       ROUND(AVG(price),2) avg_price 
FROM products
GROUP BY category_id
ORDER BY avg_price DESC;

/*9.How many warranty claims were filed in 2020?*/
SELECT COUNT(*) no_of_claims 
FROM warranty
WHERE claim_date BETWEEN '2020-01-01'AND '2020-12-31';

/*10.Identify each store and best selling day based on highest qty sold*/

WITH highest as(
SELECT store_id,
       sale_date,
       SUM(quantity) total_sales,
       RANK()OVER(PARTITION BY store_id ORDER BY SUM(quantity) DESC) RANK
FROM sales
GROUP BY store_id ,sale_date
)
SELECT store_id,sale_date,total_sales,RANK
FROM highest
WHERE RANK=1;
--------------------- MEDIUM-----------------------------------------------
/* 11. Identify least selling product of each country for each year based on total unit sold*/
WITH selling_product AS (
    SELECT
        S.product_id,
        ST.country,
        DATEPART(YEAR, S.sale_date) AS year,
        SUM(S.quantity) AS total_sales,
        RANK() OVER (
            PARTITION BY ST.country, DATEPART(YEAR, S.sale_date)
            ORDER BY SUM(S.quantity) ASC
        ) AS rnk
    FROM sales S
    JOIN stores ST
        ON S.store_id = ST.store_id
    GROUP BY
        S.product_id,
        ST.country,
        DATEPART(YEAR, S.sale_date)
)
SELECT
    product_id,
    country,
    year,
    total_sales
FROM selling_product
WHERE rnk = 1;

/* 12. How many warranty claims were filed within 180 days of a product sale?*/

   WITH warranty_claim as (
   SELECT W.sale_id,W.claim_id FROM sales S
   JOIN warranty W
   ON S.sale_id=W.sale_id
   WHERE W.claim_date >= S.sale_date AND  W.claim_date <= DATEADD(DAY, 180, S.sale_date)
   )
   SELECT COUNT(*) as total_claims FROM warranty_claim;


/*13. How many warranty claims have been filed for products launched in the last two years?*/
     WITH claims as (
     SELECT W.claim_id ,S.sale_id FROM products P
     JOIN sales S ON P.product_id=S.product_id
     JOIN warranty W ON S.sale_id=W.sale_id
     WHERE P.launch_date BETWEEN '2023-01-01' AND '2025-01-01'
     )
     SELECT COUNT(*) Total_Claims FROM claims;
/*14. List the months in the last 3 years where sales exceeded 5000 units from usa.*/
      WITH sales_done as(
      SELECT DATEPART(YEAR,S.sale_date) as year,
      DATEPART(MONTH,S.sale_date) as month,SUM(quantity) total_sales
      FROM sales S JOIN stores ST ON S.store_id=ST.store_id
      WHERE sale_date BETWEEN '2022-01-01' AND '2025-01-01' AND ST.country='USA'
      GROUP BY DATEPART(YEAR,S.sale_date),
      DATEPART(MONTH,S.sale_date)
      HAVING SUM(quantity)>5000
      )
      SELECT year,month,total_sales FROM sales_done
      order by year,month;
    

/* 15. Which product category had the most warranty claims filed in the last 2 years?*/
WITH number_of_claims as(
                       SELECT P.category_id,
                       COUNT(W.claim_date) total_claims
                       FROM products P
                       JOIN sales S on P.product_id=S.product_id
                       JOIN warranty W ON S.sale_id=W.sale_id
                       WHERE W.claim_date BETWEEN  '2023-01-01' AND '2025-12-31'
                       GROUP BY P.category_id
)
SELECT TOP 1 category_id,total_claims FROM number_of_claims
ORDER BY total_claims desc

----------------------HARD----------------------------------------------

/* 16. Determine the percentage chance of receiving claims after each purchase for each country.*/
SELECT 
    S.country,
    COUNT(DISTINCT SA.sale_id) AS total_purchases,
    COUNT(DISTINCT W.sale_id) AS purchases_with_claims,
    ROUND(
    COUNT(DISTINCT W.sale_id) * 100.0 /NULLIF(COUNT(DISTINCT SA.sale_id),0),
    2) AS claim_percentage
FROM stores S  LEFT JOIN sales SA on S.store_id=SA.store_id
LEFT JOIN warranty W ON SA.sale_id = W.sale_id
GROUP BY S.country;
    

/* 17. Analyze each stores year by year growth ratio*/
    WITH sales_yearly as (
    SELECT store_id,
           DATEPART(YEAR,sale_date) year,
           SUM(quantity) total_sales
           FROM sales
           GROUP BY
        store_id,
        DATEPART(YEAR, sale_date)),
prev_year as(
SELECT store_id,
       year,
       total_sales,
       LAG(total_sales) OVER(PARTITION BY store_id ORDER BY  year ASC) prev_sales
FROM sales_yearly
)
SELECT store_id,
       year,
       total_sales,
       prev_sales,
      CAST((total_sales - prev_sales) * 100.0 / NULLIF(prev_sales, 0) AS DECIMAL(10,2)) AS Growth_percentage
FROM prev_year;
/* 18.Compare the warranty claim rate across Low, Medium and High priced products sold in the last five years.*/
   WITH price_segment AS (
    SELECT S.sale_id,S.product_id,P.price,
        CASE 
            WHEN P.price < 100 THEN 'Low'
            WHEN P.price BETWEEN 100 AND 500 THEN 'Medium'
            ELSE 'High'
        END AS price_category
    FROM sales S JOIN products P ON S.product_id=P.product_id
    WHERE S.sale_date >= '2020-01-01'
),
claims_data AS (
    SELECT P.price_category,COUNT(DISTINCT P.sale_id) AS total_sales,COUNT(DISTINCT W.sale_id) AS total_claims
    FROM price_segment P
    LEFT JOIN warranty W ON P.sale_id = W.sale_id
    GROUP BY P.price_category
)
SELECT price_category,total_sales,total_claims,ROUND(total_claims * 100.0 / NULLIF(total_sales, 0),2 )AS claim_percentage
FROM claims_data
ORDER BY price_category; 
   
/* 19. Identify the store with the highest percentage of "Paid Repaired" claims in relation to total
claims filed.*/
 WITH store_claims AS (
    SELECT 
        S.store_id,
        COUNT(*) AS total_claims,
        SUM(CASE WHEN W.repair_status = 'Paid Repaired' THEN 1 ELSE 0 END) AS paid_repaired_claims
    FROM sales S
    JOIN warranty W 
    ON S.sale_id = W.sale_id
    GROUP BY S.store_id
)
SELECT TOP 1
    store_id,
    ROUND((paid_repaired_claims * 100.0) / total_claims, 2) AS percentage
FROM store_claims
ORDER BY percentage DESC,total_claims desc;
           
/* 20.Write SQL query to calculate the monthly running total of sales for each store over the past
four years and compare the trends across this period?*/
WITH monthly_sales AS (
    SELECT store_id,DATEPART(YEAR, sale_date) AS year,DATEPART(MONTH, sale_date) AS month,
        SUM(quantity) AS monthly_sales
    FROM sales
    WHERE sale_date BETWEEN '2021-01-01' AND '2024-08-22'
    GROUP BY store_id,DATEPART(YEAR, sale_date),DATEPART(MONTH, sale_date)
),
running_total AS (
    SELECT 
        store_id,year,month,monthly_sales,
        SUM(monthly_sales) OVER (PARTITION BY store_id ORDER BY year, month) AS running_total
    FROM monthly_sales
)
SELECT store_id,year,month,monthly_sales,running_total
FROM running_total
ORDER BY store_id, year, month;


/* Extra analysis: claim rate by product, sales from 2020 */
SELECT P.product_name,
       COUNT(DISTINCT S.sale_id) AS total_sales,
       COUNT(DISTINCT W.sale_id) AS sales_with_claims,
       CAST(COUNT(DISTINCT W.sale_id) * 100.0
            / COUNT(DISTINCT S.sale_id) AS DECIMAL(5,2)) AS claim_percentage
FROM sales S
JOIN products P ON S.product_id = P.product_id
LEFT JOIN warranty W ON S.sale_id = W.sale_id
WHERE S.sale_date >= '2020-01-01'
GROUP BY P.product_name
ORDER BY claim_percentage DESC;



