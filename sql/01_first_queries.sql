.mode markdown

CREATE VIEW mmr AS
  SELECT * FROM
  'data/raw/mmr_data_us_counties_v2.csv';

SELECT * FROM mmr LIMIT 5;

DESCRIBE mmr;

SELECT SY2019_20
FROM mmr
WHERE SY2019_20 LIKE '%*%'
LIMIT 3;

SELECT State, County, SY2024_25
FROM mmr
WHERE State = 'TX'
  AND SY2024_25 < 0.90;

SELECT State, County, SY2024_25
FROM mmr
ORDER BY SY2024_25
LIMIT 3;

SELECT COUNT(*) FROM mmr WHERE SY2023_24 = NULL;
SELECT COUNT(*) FROM mmr WHERE SY2023_24 IS NULL;

SELECT COUNT(*), COUNT(SY2024_25),
       MIN(SY2024_25), MAX(SY2024_25),
       AVG(SY2024_25), MEDIAN(SY2024_25)
FROM mmr;

SELECT State,
  COUNT(*) AS units,
  COUNT(SY2024_25) AS measured,
  ROUND(MEDIAN(SY2024_25), 3) AS med
FROM mmr
GROUP BY State
ORDER BY med DESC
LIMIT 4;

SELECT State, County, MEDIAN(SY2024_25)
FROM mmr
GROUP BY State, County;

-- Exercise (slide 29). Predictions were written before running.

-- 1. Virginia
-- prediction: 10
-- result: 133 (95 counties plus 38 independent cities, each a separate unit)
SELECT COUNT(*) FROM mmr WHERE State = 'VA';

-- 2. Below 0.95 in 2024-25
-- prediction: 15
-- result: 1851 of 2719 measured units (68%) are below the 95% target
-- interpretation (written by Claude): low coverage is the norm, not the exception.
-- counts are unweighted, so many of these are very small counties
SELECT COUNT(*) FROM mmr WHERE SY2024_25 < 0.95;

-- 3. Idaho: mean and median
-- prediction: 0.90, 0.92
-- result: 0.761, 0.795
-- interpretation (written by Claude): mean below median, a tail of very low counties
-- (Camas 0.40, Boise 0.45) pulls the mean down. MEAN is a DuckDB alias of AVG
SELECT MEAN(SY2024_25), MEDIAN(SY2024_25) FROM mmr WHERE State = 'ID';

-- 4. States with no value in 2024-25
-- prediction: 116 (a row count, but the question asked for state names)
-- result: WY and WV have 0 measured units, DC has 1.
-- AR, DE, GA and MT are not in the file at all, so GROUP BY cannot show them
SELECT State, COUNT(SY2024_25) AS measured
FROM mmr
GROUP BY State
ORDER BY measured
LIMIT 5;

-- 5. Manual check (done by Claude)
-- data/raw/mmr_data_us_counties_v2.csv, line 1544:
-- 31085,Hayes,NE,,1,1,1,0.857142857,,,0.375
-- SY2024_25 = 0.375, matches the ORDER BY ... LIMIT 3 result above
