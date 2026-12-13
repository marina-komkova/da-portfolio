WITH daily AS (
    SELECT
        a.msk_business_dt_str AS dt,
        c.main_content_type AS content_type,
        sum(a.hours) AS day_hours,
        avg(a.hours) AS session_hours
    FROM source_db.audition AS a
    JOIN source_db.content AS c ON a.main_content_id = c.main_content_id
    WHERE a.usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android', 'Букмейт Web')
      AND c.main_content_type IN ('Book', 'Audiobook')
    GROUP BY dt, content_type
)
SELECT
    content_type,
    round(avgIf(day_hours, toDayOfWeek(dt) <= 5)) AS avg_hours_per_weekday,
    round(avgIf(day_hours, toDayOfWeek(dt) >= 6)) AS avg_hours_per_weekend_day,
    round(avgIf(day_hours, toDayOfWeek(dt) >= 6) / avgIf(day_hours, toDayOfWeek(dt) <= 5) * 100 - 100) AS weekend_change_pct
FROM daily
GROUP BY content_type
ORDER BY content_type
