select combinationId from 
(
select combinationId, max(sidelength) as largest,
min(sidelength) as smallest,
sum(sidelength)-max(sidelength)-min(sidelength) as second_largest
from triangles
group by combinationid
) where second_largest+smallest>largest;

-- Approach 1

-- Self Join + Pivot

-- Approach 2

-- Pivot

-- Approach 3

-- Pure Aggregation using:

-- Plain Text
-- 2 × largest² = sum of squares
-- Approach 4

-- Conditional Aggregation