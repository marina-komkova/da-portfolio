SELECT
    usage_country_name AS country,
    usage_platform_ru AS platform,
    count() AS sessions,
    round(avg(hours_sessions_long), 3) AS avg_len,
    round(stddevPop(hours_sessions_long), 3) AS std_len,
    round(stddevPop(hours_sessions_long) / avg(hours_sessions_long), 2) AS cv
FROM source_db.audition
WHERE usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')
GROUP BY country, platform
HAVING avg(hours_sessions_long) > 0
ORDER BY cv DESC
LIMIT 10
