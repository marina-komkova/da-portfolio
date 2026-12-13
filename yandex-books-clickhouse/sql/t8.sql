SELECT count() AS magic_books
FROM source_db.content
WHERE has(published_topic_title_list, 'Магия')
