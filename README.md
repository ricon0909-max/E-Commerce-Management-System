# E-Commerce Management System — SQL Assignment

This folder contains the full solution for the "Simple E-Commerce Database System" assignment (Batch 12, Module 5).

## Files

| File | What it is |
|---|---|
| `ecommerce.sql` | The complete, runnable SQL script — database creation, all 4 tables, sample data, updates, deletes, and every query from Parts 5–9. Every section has beginner-friendly comments explaining *why*, not just *what*. |
| `er_diagram.svg` | A simple Entity-Relationship diagram showing the 4 tables and how they connect (Customers → Orders, Categories → Products). |
| `README.md` | This file. |

## How to run it

1. Open MySQL Workbench, phpMyAdmin, or a terminal with `mysql` installed.
2. Run the whole file at once:
   - **Command line:** `mysql -u root -p < ecommerce.sql`
   - **Workbench / phpMyAdmin:** open `ecommerce.sql` and click "Execute"/"Go".
3. The script drops and recreates `ecommerce_db` at the top, so it's safe to re-run from scratch as many times as you like while practicing.

## How the script is organized

It follows the assignment's own structure exactly, in order, so you can match each block back to the task sheet:

1. **Part 1 — Database & table creation** — `ecommerce_db` plus `Customers`, `Categories`, `Products`, `Orders`, with `PRIMARY KEY` and `FOREIGN KEY` constraints as specified.
2. **Part 2 — Insert data** — 5 categories, 5 customers, 10 products, 8 orders (meets the minimums). Data is inserted in an order that respects foreign keys: categories/customers first, then products, then orders.
3. **Part 3 — Update** — one `UPDATE` each for product price, customer city, and reducing stock after a sale.
4. **Part 4 — Delete** — deletes one customer and one product. Includes a comment explaining why a customer with existing orders must have their order deleted first (foreign key protection) — a common beginner stumbling block.
5. **Part 5 — Basic queries** — all 10 required queries (filtering, sorting, `LIMIT`, `COUNT`, `AVG`).
6. **Part 6 — Aggregate functions** — `MAX`, `MIN`, `SUM`, `AVG`, `COUNT`.
7. **Part 7 — JOIN queries** — customer + orders, product + category, order + customer name, all using `INNER JOIN`.
8. **Part 8 — Search queries** — `LIKE` and `BETWEEN` examples.
9. **Part 9 — Bonus challenge** — highest-priced product, largest order, products per category (using `GROUP BY`), busiest category, and customers with at least one order.

## Getting the screenshots the assignment asks for

The submission requirements ask for screenshots of query outputs. To produce these:

1. Run `ecommerce.sql` in your tool of choice.
2. Run each `SELECT` query from Parts 5–9 one at a time (highlight just that query and execute it).
3. Screenshot the results grid after each one, and save them in a folder like `screenshots/part5_query1.png`, etc.

## Getting the GitHub link

1. Create a new repository (e.g. `ecommerce-sql-assignment`).
2. Add `ecommerce.sql`, `er_diagram.svg`, and your `screenshots/` folder.
3. Commit and push, then copy the repository URL for submission.

## Notes for future reference

- `DECIMAL(10,2)` is used for all money values instead of `FLOAT`, because floating-point types can introduce tiny rounding errors that are unacceptable for currency.
- Every `FOREIGN KEY` in this schema exists to keep data consistent — e.g. you cannot insert a product with a `category_id` that doesn't exist in `Categories`, and you cannot delete a customer while they still have rows in `Orders`.
- `LEFT JOIN` is used (instead of `INNER JOIN`) in the "products per category" bonus query specifically so that a category with zero products would still show up with a count of 0, rather than disappearing from the results.
