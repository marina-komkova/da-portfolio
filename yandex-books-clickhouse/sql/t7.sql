WITH ordered AS (
    SELECT
        usage_platform_ru AS platform,
        puid,
        app_version,
        lagInFrame(app_version) OVER (
            PARTITION BY usage_platform_ru, puid
            ORDER BY msk_business_dt_str, audition_id
            ROWS BETWEEN 1 PRECEDING AND CURRENT ROW
        ) AS prev_version,
        row_number() OVER (
            PARTITION BY usage_platform_ru, puid
            ORDER BY msk_business_dt_str, audition_id
        ) AS rn
    FROM source_db.audition
    WHERE usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')
      AND app_version IS NOT NULL
),
per_user AS (
    SELECT platform, puid, countIf(rn > 1 AND app_version != prev_version) AS updates
    FROM ordered
    GROUP BY platform, puid
)
SELECT
    platform,
    count() AS users,
    sum(updates) AS total_updates,
    round(avg(updates), 2) AS update_rate
FROM per_user
GROUP BY platform
ORDER BY platform
