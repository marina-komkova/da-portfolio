WITH sessions AS (
    SELECT
        puid,
        usage_platform_ru AS platform,
        app_version,
        msk_business_dt_str,
        audition_id,
        uniqExact(usage_platform_ru) OVER (PARTITION BY puid) AS n_of_platforms
    FROM source_db.audition
    WHERE usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')
      AND app_version IS NOT NULL
),
user_last AS (
    SELECT
        platform,
        puid,
        argMax(app_version, (msk_business_dt_str, audition_id)) AS last_version
    FROM sessions
    WHERE n_of_platforms = 1
    GROUP BY platform, puid
),
newest AS (
    SELECT DISTINCT
        platform,
        app_version AS newest_version,
        arrayMap(x -> toUInt32OrZero(x), splitByChar('.', assumeNotNull(app_version))) AS version_nums
    FROM sessions
    ORDER BY platform, version_nums DESC
    LIMIT 1 BY platform
)
SELECT
    u.platform,
    n.newest_version,
    count() AS users,
    countIf(u.last_version = n.newest_version) AS users_on_newest,
    round(countIf(u.last_version = n.newest_version) / count() * 100, 2) AS pct_on_newest
FROM user_last AS u
JOIN newest AS n ON u.platform = n.platform
GROUP BY u.platform, n.newest_version
ORDER BY u.platform
