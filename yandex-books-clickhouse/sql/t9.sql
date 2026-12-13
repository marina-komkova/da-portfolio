SELECT count() AS magic_in_title_without_tag
FROM source_db.content
WHERE main_content_name ILIKE '%магия%'
  AND NOT has(published_topic_title_list, 'Магия')
  AND NOT has(published_topic_title_list, 'Художественная литература')
