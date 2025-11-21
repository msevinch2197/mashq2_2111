SELECT name, description
FROM categories
WHERE parent_id IS NULL;

SELECT parent_id AS main_category_id,
       COUNT(*) AS subcategory_count
FROM categories
WHERE parent_id IS NOT NULL
GROUP BY parent_id;

SELECT *
FROM categories
WHERE created_at > '2024-01-16'
ORDER BY created_at;

SELECT c.*
FROM categories c
JOIN categories p ON c.parent_id = p.id
WHERE p.name = 'Elektronika';

SELECT id, name, created_at
FROM categories
WHERE name LIKE '%lar';

SELECT *
FROM categories
ORDER BY created_at
LIMIT 3;
