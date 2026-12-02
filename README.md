# NaijaMart Inventory Management Database (MySQL)

A relational inventory management database built with **MySQL** for **NaijaMart**, designed to store, retrieve, filter, sort, update, and delete Nigerian retail product records.

## 📂 Repository Contents

- **`naijamart_inventory.sql`** – Complete MySQL script containing database creation, table schema, sample records, and CRUD/filtering queries.
- **`screenshots/`** – Output screenshots verifying database/table structure and query results (`SELECT`, `UPDATE`, and `DELETE`).

## 🗄️ Database & Table Schema

- **Database:** `naijamart_db`
- **Table:** `products`

| Column | Data Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `id` | `INT` | `PRIMARY KEY`, `AUTO_INCREMENT` | Unique product identifier |
| `name` | `VARCHAR(100)` | `NOT NULL`, `UNIQUE` | Product name |
| `description` | `TEXT` | — | Detailed product description |
| `category` | `VARCHAR(100)` | `NOT NULL` | Product category (e.g., Beverages, Electronics) |
| `price` | `DECIMAL(10, 2)` | `NOT NULL`, `DEFAULT 0.00` | Product price in Naira (₦) |
| `quantity` | `INT` | `NOT NULL`, `DEFAULT 0` | Available stock quantity |
| `created_at` | `TIMESTAMP` | `DEFAULT CURRENT_TIMESTAMP` | Timestamp when the record was added |

## 🚀 Features Implemented

1. **Database & Table Setup:** Created `naijamart_db` and structured the `products` table with appropriate data types and constraints.
2. **Data Insertion:** Populated 10 realistic Nigerian market products (e.g., Mama Gold Rice, Indomie Noodles, Devon Kings Cooking Oil, Peak Milk, Milo, Binatone Fan, Oraimo Power Bank).
3. **Data Retrieval (`SELECT` & `WHERE`):** Queried all records, specific columns, category filters, items priced above ₦5,000, and low-stock items (quantity < 10).
4. **Sorting & Limiting (`ORDER BY` & `LIMIT`):** Sorted items alphabetically, ranked by price (highest to lowest), and retrieved the 5 cheapest items and top 3 stocked products.
5. **Data Modification (`UPDATE`):** Safely updated product prices, stock quantities, and categories using `WHERE` clauses.
6. **Data Removal (`DELETE`):** Removed a specific product by `id` and verified the updated table state.

## 🛠️ How to Run

1. Open **MySQL Workbench** (or any MySQL client).
2. Open `naijamart_inventory.sql`.
3. Execute the script to create `naijamart_db`, populate the `products` table, and run all queries.
