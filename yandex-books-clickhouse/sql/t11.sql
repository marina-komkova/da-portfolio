SELECT
    usage_platform_ru AS platform,
    count() AS sessions,
    round(avg(hours_sessions_long), 3) AS avg_len,
    round(stddevPop(hours_sessions_long), 3) AS std_len,
    round(stddevPop(hours_sessions_long) / avg(hours_sessions_long), 2) AS cv,
    round(max(hours_sessions_long), 1) AS max_len
FROM source_db.audition
WHERE usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')
  AND usage_country_name = 'Латвия'
GROUP BY platform
ORDER BY cv DESC
