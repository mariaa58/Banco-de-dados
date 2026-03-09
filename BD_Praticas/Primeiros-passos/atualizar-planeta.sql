select
    *
from
    planeta;

UPDATE planeta
SET id = CASE id
    WHEN 600 THEN 6
    WHEN 200 THEN 2
    WHEN 300 THEN 3
    WHEN 400 THEN 4
    WHEN 500 THEN 5
END;