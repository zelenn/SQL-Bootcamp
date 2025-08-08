WITH latest_currency_data AS (
    SELECT 
        c.id,
        c.name,
        c.rate_to_usd
    FROM 
        currency c
    INNER JOIN (
        SELECT 
            id, 
            MAX(updated) AS latest_update
        FROM 
            currency
        GROUP BY 
            id
    ) cu ON cu.id = c.id AND cu.latest_update = c.updated
)
SELECT 
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    bal_group.type,
    bal_group.total_volume AS volume,
    COALESCE(curr_data.name, 'not defined') AS currency_name,
    COALESCE(curr_data.rate_to_usd, 1) AS last_rate_to_usd,
    bal_group.total_volume * COALESCE(curr_data.rate_to_usd, 1) AS total_volume_in_usd
FROM 
    (SELECT 
        b.user_id,
        b.type,
        b.currency_id,
        SUM(b.money) AS total_volume
     FROM 
        balance b
     GROUP BY 
        b.user_id, 
        b.type, 
        b.currency_id
    ) bal_group
LEFT JOIN 
    "user" u ON bal_group.user_id = u.id
LEFT JOIN 
    latest_currency_data curr_data ON bal_group.currency_id = curr_data.id
ORDER BY 
    COALESCE(u.name, 'not defined') DESC,
    COALESCE(u.lastname, 'not defined'),
    bal_group.type ASC;
