SELECT
    c.main_author_name AS author,
    round(sumIf(a.hours, c.main_content_type = 'Book'), 2) AS total_hours,
    uniqExactIf(c.main_content_id, c.main_content_type = 'Book') AS unique_books,
    round(avgIf(a.hours, c.main_content_type = 'Audiobook'
                AND a.usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')), 2) AS avg_audiobook_hours_mobile
FROM source_db.audition AS a
JOIN source_db.content AS c ON a.main_content_id = c.main_content_id
WHERE a.usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android', 'Букмейт Web')
GROUP BY author
HAVING countIf(c.main_content_type = 'Audiobook') > 0
ORDER BY total_hours DESC
LIMIT 10
