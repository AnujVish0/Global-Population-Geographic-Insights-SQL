use world;

select * from city;
select * from country;
select * from countrylanguage;

-- Objective 1 
-- Task 1.1: Display the list of all countries available in the database.
SELECT Name 
FROM Country;
-- task 2 Find the first 10 countries along with their population.
select name , population 
from country
LIMIT 10;


-- task 3 Identify countries located in Asia, Europe and Africa. 
select name , continent from country 
where continent in ('asia','europe','africa');

-- task 4 Find cities having a population greater than 5 million and display them in descending order of population.

SELECT Name, Population 
FROM City 
WHERE Population > 5000000 
ORDER BY Population DESC;


-- Objective 2 
-- task 1 Display each city along with its corresponding country name.
SELECT City.Name AS City_Name, Country.Name AS Country_Name 
FROM City 
JOIN Country ON City.CountryCode = Country.Code;

-- Task 2.2: Display each country's name along with its capital city.
SELECT Country.Name AS Country_Name, City.Name AS Capital_City 
FROM Country 
JOIN City ON Country.Capital = City.ID;

-- Task 2.3: Prepare a report containing country name, city name, and language spoken.
SELECT Country.Name AS Country_Name, City.Name AS City_Name, CountryLanguage.Language 
FROM Country 
JOIN City ON Country.Code = City.CountryCode 
JOIN CountryLanguage ON Country.Code = CountryLanguage.CountryCode;

-- Task 2.4: Identify countries for which no city information is available in the city table.
SELECT Country.Name 
FROM Country 
LEFT JOIN City ON Country.Code = City.CountryCode 
WHERE City.ID IS NULL;

-- Objective 3: Analyse Population and Prepare Reports
-- Task 1:  Calculate the total number of countries in each continent.
SELECT Continent, COUNT(*) AS Total_Countries 
FROM Country 
GROUP BY Continent;

-- Task 3.2: Calculate the total population of each continent.

SELECT Continent, SUM(Population) AS Total_Population 
FROM Country 
GROUP BY Continent;

-- Task 3.3: Calculate the average country population for each continent.

SELECT Continent, AVG(Population) AS Avg_Population 
FROM Country 
GROUP BY Continent;


-- Task 3.4: Identify continents having a total population greater than 500 million.

SELECT Continent, SUM(Population) AS Total_Population 
FROM Country 
GROUP BY Continent 
HAVING SUM(Population) > 500000000;

-- Objective 4:  Perform Advanced Data Analysis

-- Task 4.1: Identify countries having a population greater than 100 million.
SELECT Name, Population 
FROM Country 
WHERE Population > 100000000;

-- Task 4.2: Find the top 5 most populated countries within each continent.
WITH RankedCountries AS (
    SELECT Name, Continent, Population,
           ROW_NUMBER() OVER (PARTITION BY Continent ORDER BY Population DESC) AS `Rank`
    FROM Country
)
SELECT Name, Continent, Population 
FROM RankedCountries 
WHERE `Rank` <= 5;

-- Task 4.3: Calculate the percentage contribution of each country's population to its continent's total population.
SELECT Name, Continent, Population,
       (Population / SUM(Population) OVER (PARTITION BY Continent)) * 100 AS Population_Percentage 
FROM Country;
 
-- Task 4.4: Identify countries whose population is greater than the average population of their respective continent.
SELECT c.Name, c.Continent, c.Population 
FROM Country c
WHERE c.Population > (
    SELECT AVG(Population) 
    FROM Country 
    WHERE Continent = c.Continent
);

-- Objective 5 
-- Task 5.1: Create a stored procedure that displays countries based on a continent selected by the user.
DELIMITER //
CREATE PROCEDURE GetCountriesByContinent(IN selected_continent VARCHAR(50))
BEGIN
    SELECT Name, Population 
    FROM Country 
    WHERE Continent = selected_continent;
END //
DELIMITER ;

CALL GetCountriesByContinent('Europe');


-- Task 5.2: Create a stored procedure that displays the top 5 most populated cities for a selected country.
DELIMITER //
CREATE PROCEDURE GetTop5CitiesByCountry(IN country_name VARCHAR(50))
BEGIN
    SELECT City.Name, City.Population 
    FROM City 
    JOIN Country ON City.CountryCode = Country.Code 
    WHERE Country.Name = country_name 
    ORDER BY City.Population DESC 
    LIMIT 5;
END //
DELIMITER ;
  CALL GetTop5CitiesByCountry('India');
-- Task 5.3: Create a stored procedure that calculates the number of official languages recorded for each country.
DELIMITER //
CREATE PROCEDURE GetOfficialLanguagesCount()
BEGIN
    SELECT Country.Name, COUNT(*) AS Official_Languages_Count 
    FROM CountryLanguage 
    JOIN Country ON CountryLanguage.CountryCode = Country.Code 
    WHERE CountryLanguage.IsOfficial = 'T' 
    GROUP BY Country.Name;
END //
DELIMITER ;
CALL GetOfficialLanguagesCount();
-- Task 5.4: Create a stored procedure that generates a population summary for a selected continent.
DELIMITER //
CREATE PROCEDURE GetContinentPopulationSummary(IN selected_continent VARCHAR(50))
BEGIN
    SELECT 
        COUNT(*) AS Total_Countries,
        SUM(Population) AS Total_Population,
        AVG(Population) AS Avg_Population,
        MAX(Population) AS Highest_Population,
        MIN(Population) AS Lowest_Population
    FROM Country 
    WHERE Continent = selected_continent;
END //
DELIMITER ;
CALL GetContinentPopulationSummary('Asia');


--  Objective 6 
-- Task 6.1: Create a separate audit table to store city population changes.
CREATE TABLE CityPopulationAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    CityID INT,
    CityName VARCHAR(35),
    OldPopulation INT,
    NewPopulation INT,
    ChangeDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DESCRIBE CityPopulationAudit;
SHOW CREATE TABLE CityPopulationAudit;
INSERT INTO CityPopulationAudit (CityID, CityName, OldPopulation, NewPopulation)
VALUES (1, 'TestCityA', 1000, 1500),
       (2, 'TestCityB', 2000, 2500);

SELECT * FROM CityPopulationAudit;


-- Task 6.2: Create a trigger that automatically records old and new population whenever a city's population is updated.
DELIMITER //
CREATE TRIGGER AfterCityPopulationUpdate
AFTER UPDATE ON City
FOR EACH ROW
BEGIN
    IF OLD.Population <> NEW.Population THEN
        INSERT INTO CityPopulationAudit (CityID, CityName, OldPopulation, NewPopulation)
        VALUES (OLD.ID, OLD.Name, OLD.Population, NEW.Population);
    END IF;
END //
DELIMITER ;

SHOW TRIGGERS WHERE `Table` = 'City';
SELECT ID, Name, Population 
FROM City 
WHERE Name = 'Kabul';

SELECT COUNT(*) AS RowsBefore FROM CityPopulationAudit;

-- Task 6.3: Update the population of a city and verify whether the trigger has stored the changes.
-- Update statement
UPDATE City 
SET population = population + 100000 
WHERE Name = 'Kabul';

-- Verification query
SELECT * FROM CityPopulationAudit;

-- Task 6.4: Generate a report displaying the complete history of city population changes.
SELECT AuditID, CityID, CityName, OldPopulation, NewPopulation, ChangeDate 
FROM CityPopulationAudit 
ORDER BY ChangeDate DESC;





