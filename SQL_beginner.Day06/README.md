# Day 06 - SQL Bootcamp
## _Implementing Discounts and Data Governance_

This day focuses on enhancing the database model with discount functionality while ensuring data consistency and governance.

---

![schema](misc/images/schema.png)

## Database Schema Extension

- **person_discounts** (new table):
  `id`, `person_id`, `pizzeria_id`, `discount` - Stores personalized discounts

---

## Exercises

### ✅ Exercise 00 - Discounts for everyone  
Task: Create `person_discounts` table with proper constraints  
Concept: Data model extension  
Technique: Foreign key constraints with naming pattern  
SQL: `CREATE TABLE` with `PRIMARY KEY` and `FOREIGN KEY`

### ✅ Exercise 01 - Set personal discounts  
Task: Calculate and insert discounts based on order history  
Concept: Conditional discount logic  
Technique: `INSERT SELECT` with `CASE WHEN`  
SQL: Row numbering for PK generation

### ✅ Exercise 02 - Recalculate order history  
Task: Show orders with original and discounted prices  
Concept: Price transformation  
Technique: Join with new discount table  
SQL: Multi-table join with arithmetic

### ✅ Exercise 03 - Ensure uniqueness  
Task: Create composite unique index  
Concept: Data integrity  
Technique: Multi-column indexing  
SQL: `CREATE UNIQUE INDEX` with `EXPLAIN ANALYZE`

### ✅ Exercise 04 - Enforce data consistency  
Task: Add constraints to discount table  
Concept: Data validation  
Technique: Check constraints and defaults  
SQL: `ALTER TABLE` with `CHECK`, `DEFAULT`

### ✅ Exercise 05 - Document data model  
Task: Add table and column comments  
Concept: Data governance  
Technique: Metadata documentation  
SQL: `COMMENT ON TABLE` and `COMMENT ON COLUMN`

### ✅ Exercise 06 - Automate ID generation  
Task: Implement sequence for primary keys  
Concept: Safe ID management  
Technique: Sequence synchronization  
SQL: `CREATE SEQUENCE` with `ALTER TABLE DEFAULT`