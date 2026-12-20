SELECT
    POVLL AS poverty_level,
    COUNT(*) AS sample_size,
    SUM(SPD) AS spd_cases,
    ROUND(100.0 * AVG(SPD), 2) AS spd_percentage
FROM chis_adults
GROUP BY POVLL
ORDER BY POVLL;
