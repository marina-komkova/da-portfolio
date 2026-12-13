SELECT
    c.main_content_name AS book_name,
    c.main_author_name AS author,
    round(sum(a.hours), 2) AS total_hours,
    round(avgIf(a.hours, c.main_content_type = 'Book'), 2) AS avg_book_hours,
    round(avgIf(a.hours, c.main_content_type = 'Audiobook'), 2) AS avg_audiobook_hours
FROM source_db.audition AS a
JOIN source_db.content AS c ON a.main_content_id = c.main_content_id
WHERE a.usage_platform_ru IN ('Букмейт iOS', 'Букмейт Android')
  AND c.main_content_type IN ('Book', 'Audiobook')
GROUP BY book_name, author
HAVING countIf(c.main_content_type = 'Book') > 0
   AND countIf(c.main_content_type = 'Audiobook') > 0
ORDER BY total_hours DESC
LIMIT 5
