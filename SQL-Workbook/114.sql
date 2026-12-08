
CREATE TABLE contacts (
  id INT,
  name VARCHAR(100),
  email VARCHAR(100),
  phone VARCHAR(100)
);

INSERT INTO contacts VALUES
  (1, 'Amit', 'amit@x.com', '111'),
  (2, 'Amit', 'amit@x.com', '111'),
  (3, 'Bina', 'bina@y.com', '222'),
  (4, 'Chetan', 'chetan@z.com', '333'),
  (5, 'Bina', 'bina@y.com', '222'),
  (6, 'Amit', 'amit@x.com', '999'),
  (7, 'Dev', NULL, '444'),
  (8, 'Dev', NULL, '444');

--Approach 1
--SPLIT_PART()	Get specific part after split	SPLIT_PART('A,B,C',',',2) → B
select email,split_part(email,'@',2) as domain from contacts
where email is not NULL
group by email;

--APproach 2
--using instr() - INSTR() stands for IN String. It returns the position of a substring within a string.
-- INSTR(string, substring) but not there in snowflake

-- Approach 3
-- POSITION(substr IN str)	Same purpose, ANSI-standard syntax
-- SUBSTRING() / SUBSTR()	Extract part of string	SUBSTR('abcdef',2,3) → bcd
select email,  substr(email, position('@' in email) +1) as domain from contacts
where email is not null
group by email;

-- App - 4
-- REGEXP_SUBSTR(email, '@([^@]+)$', 1, 1, 'e')	Captures the text after the final @. Returns NULL if there’s no match.
select email, regexp_substr(email, '@([^@]+)$',1,1,'e') as domain from contacts
where email is not null
group by email;

--App-5
-- SPLIT(email, '@')[1]::VARCHAR	Splits the email into an array and takes the second element. Array indexes start at 0
select email, split(email, '@')[1]::varchar as domain from contacts
where email is not null 
group by email;

--app-6
SELECT DISTINCT
    email,
    STRTOK(email, '@', 2) AS domain
FROM contacts
WHERE email IS NOT NULL;

--using lateral flatten

select distinct c.email, 
       f.value::varchar as domain
from contacts as c,
       LATERAL FLATTEN(input=> split(email, '@')) as f
where c.email is not null and f.index =1;


