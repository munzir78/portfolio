create database covid2020;
use covid2020;
-- select * from coviddeaths order by 3,4;

SELECT Location, date, total_cases, new_cases, total_deaths, population 
FROM coviddeaths 
ORDER BY total_cases ASC;

-- looking at total cases vs total death
Select Location, date, total_cases, total_deaths, (total_deaths/total_cases)*100 as DeathPercentage
From coviddeaths where location like '%stan%' -- this shows country wise death
ORDER BY total_cases IS NULL DESC, total_cases ASC;

-- population vs getting covid

SELECT 
    Location, 
    date,
    population,
    total_cases, 
    (total_deaths / population) * 100 AS affectedPercentage
FROM coviddeaths
ORDER BY total_cases ASC;

SELECT 
    Location, 
    Population, 
    MAX(total_cases) AS HighestInfectionCount,  
    MAX((total_cases / Population)) * 100 AS PercentPopulationInfected
FROM coviddeaths
-- WHERE location LIKE '%states%'
GROUP BY Location, Population
ORDER BY PercentPopulationInfected DESC;


-- showing countries with highest no of death per population 
Select Location, MAX(cast(Total_deaths as signed)) as TotalDeathCount
From coviddeaths
Where continent is not null 
Group by Location
order by TotalDeathCount desc;
