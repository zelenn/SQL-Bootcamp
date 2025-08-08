COMMENT ON TABLE person_discounts IS 'table stores personal discounts for each person and pizzeria pair.';
COMMENT ON COLUMN person_discounts.id IS 'primary key for the person_discounts table, uniquely identifies each discount record.';
COMMENT ON COLUMN person_discounts.person_id IS 'foreign key referencing the person who receives the discount, linking to the person table.';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'foreign key referencing the pizzeria where the discount is applicable, linking to the pizzeria table.';
COMMENT ON COLUMN person_discounts.discount IS 'discount value as a percentage, applicable for the specific person and pizzeria pair.';
