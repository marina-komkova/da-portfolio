SELECT
    usage_geo_id_name AS city,
    round(sum(hours)) AS total_hours,
    round(sumIf(hours, usage_platform_ru = 'Букмейт iOS')) AS ios_hours,
    round(sumIf(hours, usage_platform_ru = 'Букмейт Android')) AS android_hours
FROM source_db.audition
WHERE usage_country_name = 'Россия'
  AND usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')
  AND usage_geo_id_name != 'Россия'
  AND usage_geo_id_name NOT LIKE '%федеральный округ%'
GROUP BY city
ORDER BY total_hours DESC
LIMIT 20
