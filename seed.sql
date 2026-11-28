-- À charger après schema.sql dans une base de démonstration vide.
PRAGMA foreign_keys = ON;
BEGIN TRANSACTION;

-- Compte fictif destiné aux requêtes SQL, sans mot de passe de connexion.
INSERT INTO users (id, username, password_hash, created_at)
VALUES (1, 'demo_etudiant', '!', '2026-11-30 09:00:00');

INSERT INTO products (id, name, price_cents, stock) VALUES
    (1, 'Sandwich aux légumes', 450, 12),
    (2, 'Pomme', 100, 25);

INSERT INTO menus (id, name, price_cents)
VALUES (1, 'Formule du midi', 500);

INSERT INTO menu_products (menu_id, product_id) VALUES (1, 1), (1, 2);
INSERT INTO menu_weekdays (menu_id, weekday) VALUES (1, 1), (1, 2);
INSERT INTO closing_days (date, reason) VALUES ('2026-12-25', 'Fermeture de Noël');

INSERT INTO orders (id, user_id, pickup_date, created_at)
VALUES (1, 1, '2026-12-01', '2026-11-30 12:00:00');

INSERT INTO order_items (order_id, product_id, menu_id, quantity, unit_price_cents) VALUES
    (1, NULL, 1, 1, 500),
    (1, 2, NULL, 2, 100);

COMMIT;
