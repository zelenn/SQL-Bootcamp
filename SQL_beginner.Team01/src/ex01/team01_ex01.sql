WITH currency_data AS (
    SELECT 
        DISTINCT ON (b.user_id, b.currency_id, b.money)
        COALESCE(u.name, 'not defined') AS name,
        COALESCE(u.lastname, 'not defined') AS lastname,
        c.name AS currency_name,
        b.money,
        COALESCE(
            (SELECT c1.rate_to_usd 
             FROM currency c1 
             WHERE c1.id = b.currency_id 
             AND c1.updated < b.updated 
             ORDER BY c1.updated DESC 
             LIMIT 1),
            (SELECT c2.rate_to_usd 
             FROM currency c2 
             WHERE c2.id = b.currency_id 
             AND c2.updated > b.updated 
             ORDER BY c2.updated ASC 
             LIMIT 1)
        ) AS rate_to_usd
    FROM 
        balance b
    INNER JOIN 
        currency c ON c.id = b.currency_id
    LEFT JOIN 
        "user" u ON u.id = b.user_id
    ORDER BY 
        b.user_id, 
        b.currency_id, 
        b.money, 
        b.updated DESC
)
SELECT 
    name,
    lastname,
    currency_name,
    money * COALESCE(rate_to_usd, 1) AS currency_in_usd
FROM 
    currency_data
ORDER BY 
    name DESC, 
    lastname ASC, 
    currency_name ASC;
