WITH users AS (
    SELECT
        a.puid,
        sumIf(a.hours, c.main_content_type = 'Book') AS book_hours,
        sumIf(a.hours, c.main_content_type = 'Audiobook') AS audio_hours,
        book_hours / (book_hours + audio_hours) AS book_share,
        audio_hours / (book_hours + audio_hours) AS audio_share,
        if(sumIf(a.hours, a.usage_platform_ru = 'Букмейт iOS')
           >= sumIf(a.hours, a.usage_platform_ru = 'Букмейт Android'),
           'iOS', 'Android') AS main_platform
    FROM source_db.audition AS a
    JOIN source_db.content AS c ON a.main_content_id = c.main_content_id
    WHERE a.usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')
    GROUP BY a.puid
    HAVING book_hours + audio_hours > 0
)
SELECT
    main_platform,
    countIf(book_share >= 0.7) AS readers,
    countIf(audio_share >= 0.7) AS listeners,
    countIf(book_share < 0.7 AND audio_share < 0.7) AS both,
    if(listeners = 0, NULL, round(readers / listeners, 2)) AS readers_to_listeners
FROM users
GROUP BY main_platform
ORDER BY main_platform
