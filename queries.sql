-- Produits disponibles à la vente.
SELECT name, price_cents, stock
FROM products
WHERE is_available = 1 AND stock > 0
ORDER BY name;

-- Composition et jours de service des menus.
SELECT m.name AS menu, p.name AS produit
FROM menu_products AS mp
JOIN menus AS m ON m.id = mp.menu_id
JOIN products AS p ON p.id = mp.product_id
ORDER BY m.id, p.name;

SELECT m.name AS menu, mw.weekday AS jour
FROM menu_weekdays AS mw
JOIN menus AS m ON m.id = mw.menu_id
ORDER BY m.id, mw.weekday;

SELECT date, reason FROM closing_days ORDER BY date;

-- Total au prix enregistré lors de la commande. La commande de démonstration vaut 700 centimes.
SELECT o.id, u.username, o.pickup_date, o.status,
       COALESCE(SUM(i.quantity * i.unit_price_cents), 0) AS total_cents
FROM orders AS o
JOIN users AS u ON u.id = o.user_id
LEFT JOIN order_items AS i ON i.order_id = o.id
GROUP BY o.id, u.username, o.pickup_date, o.status
ORDER BY o.id;

-- Une base cohérente renvoie zéro ligne pour ce contrôle.
PRAGMA foreign_key_check;
