SELECT
    round(avgIf(length(published_topic_title_list), has(published_topic_title_list, 'Магия')), 2) AS avg_categories_magic,
    round(avg(length(published_topic_title_list)), 2) AS avg_categories_all
FROM source_db.content
