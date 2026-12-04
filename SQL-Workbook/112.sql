CREATE TABLE Transactions (
  TransactionID INT,
  CustomerID INT,
  "Transaction" VARCHAR(100),
  Amount INT,
  Status VARCHAR(100)
);
INSERT INTO Transactions VALUES
  (1, 1, 'Credit', 1000, 'Pass'),
  (2, 1, 'Debit', 200, 'Pass'),
  (3, 1, 'Credit', 500, 'Fail'),
  (4, 1, 'Credit', 600, 'Pass'),
  (5, 1, 'Debit', 1200, 'Pass'),
  (6, 2, 'Debit', 200, 'Fail'),
  (7, 2, 'Credit', 100, 'Pass'),
  (8, 2, 'Debit', 50, 'Pass');

select * from Transactions;

select customerID, 
     SUM
     (CASE WHEN status LIKE 'Pass' AND "Transaction" LIKE 'Credit'
     THEN AMOUNT
     WHEN status LIKE 'Pass' AND "Transaction" LIKE 'Debit'
     THEN -AMOUNT 
     ELSE 0 end) as Balance,
     SUM(case when status LIKE 'Fail' AND "Transaction" LIKE 'Credit' 
     then AMOUNT
     else 0 end) as Uncleared_Sum    
from TRANSACTIONS
group by customerID
;

--using pivot

-- first create a new column with status and transaction as per our comparision
with CTE AS(
    SELECT customerID,
    Status || ':' || "Transaction" as derived_column,
    amount
    from TRANSACTIONS
)
select customerID,
credits-debits as balance,
failures as Uncleared_Sum
from CTE
PIVOT(
  sum(amount) 
  for Derived_Column IN('Pass:Credit' as Credits, 'Pass:Debit' as Debits, 'Fail:Credit' as Failures)
  -- DEFAULT on Null (0)
)


--Approach-3 
--using joins and individual columns derived from CTE
WITH customers AS
(
   select DISTINCT customerID from TRANSACTIONS
),
balances AS(
    select customerID,
    SUM(IFF("Transaction" = 'Credit', AMOUNT, -AMOUNT)) as balance
    from TRANSACTIONS
    where STATUS='Pass' AND 
    "Transaction" IN ('Credit', 'Debit')
    group by customerID
),
Uncleared_Sum AS (
    select customerID,
    sum(amount) as uncleared_sum
    from TRANSACTIONS
    where status='Fail' AND "Transaction"='Credit'
    group by customerID
)
select c.customerID, 
       coalesce(b.balance,0),
       coalesce(us.uncleared_sum,0)
       from customers c left join balances b
       on c.CUSTOMERID=b.CUSTOMERID
       left join uncleared_sum us
       on b.CUSTOMERID=us.CUSTOMERID
order by c.CUSTOMERID;