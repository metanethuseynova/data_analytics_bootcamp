# RetailHub – Retail Sales and Inventory Management System

## Project Overview

**RETAILMANAGEMENTSYSTEM** is a SQL Server database project designed to manage the daily operations of a retail business.

The system manages  customers, employees, branches, suppliers, products, sales, payments, inventory movements and product returns.

The main goal of this project is to build a structured relational database and apply SQL concepts to solve real business problems.

## Business Scenario

Imagine a retail company operating in several cities across Azerbaijan.

The company sells different products through multiple branches. Each branch has employees, manages its own inventory, and processes customer orders.

For example:

1. A customer places an order at the Baku branch.
2. An employee creates the order in the system.
3. Products are added to the order with their quantities and prices.
4. The system calculates the order total, including discounts.
5. The customer makes a payment.
6. When the order is completed, the product quantities are reduced from inventory.
7. Every stock change is recorded in the StockMovements table.
8. If a customer returns a product, the return is validated and the inventory is updated.

This project uses SQL Server to manage these operations and maintain data consistency.

## Database Structure

The database consists of **12 relational tables**:

| Table | Description |
|---|---|
| Customers | Stores customer information |
| Branches | Stores branch details and locations |
| Suppliers | Stores supplier information |
| Categories | Organizes products into categories |
| Employees | Stores employee information |
| Products | Stores product details, prices, and stock levels |
| Campaigns | Stores promotional campaigns |
| Orders | Stores customer orders |
| OrderDetails | Stores products included in each order |
| Payments | Records customer payments |
| StockMovements | Tracks inventory changes |
| Returns | Records returned products and refunds |

## Key Business Rules

The database includes business rules to protect data accuracy and support realistic operations.

- Only active customers, employees, branches, and products can be used for new sales.
- Product prices, costs, and stock quantities cannot be negative.
- Order quantities must be greater than zero.
- Discount percentages must be between 0 and 100.
- Required dates cannot be earlier than order dates.
- Payments cannot exceed the total order amount.
- Only completed orders are included in revenue calculations.
- Cancelled orders are excluded from sales revenue.
- Stock quantities are updated when an order is completed.
- Inventory changes are recorded in StockMovements.
- Returned quantities cannot exceed the quantities originally purchased.
- Approved returns update inventory and record the corresponding stock movement.

## SQL Concepts Applied

### 1. Database Design
- Relational database structure
- Primary keys and foreign keys
- Identity columns
- UNIQUE, CHECK, and DEFAULT constraints
- Relationships between tables

### 2. Queries
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Aggregate functions
- Subqueries
- CASE expressions

### 3. Views

Views are used to simplify reporting and make business information easier to access.

Examples:
- `vw_ProductDetails` – product information with category and supplier details.
- `vw_CustomerSpending` – customer order counts and spending.
- Sales and inventory reporting views.

### 4. Stored Procedures

Stored procedures are used to perform business operations.

Examples:
- Creating customer orders
- Adding products to orders
- Processing payments
- Completing orders
- Approving product returns

### 5. Functions

User-defined functions are used to calculate and return specific values.

Examples:
- Calculating product profit
- Calculating order-related values
- Supporting reusable business calculations

### 6. Triggers

Triggers automatically respond to changes in database tables.

Examples:
- Updating product stock after order completion.
- Recording inventory movements.
- Updating inventory after an approved return.

### 7. Transactions

Transactions help maintain data consistency when multiple operations must succeed together.

The project uses:
- `BEGIN TRANSACTION`
- `COMMIT`
- `ROLLBACK`
- Error handling

For example, if an order cannot be completed because there is insufficient stock, the transaction can be rolled back to prevent incomplete database changes.

## Real Business Analysis Examples

The database can support questions that retail managers and data analysts may need to answer:

- What is the total revenue from completed orders?
- Which products generate the highest profit?
- Which customers spend the most?
- Which branches process the most orders?
- Which products have low stock levels?
- How many orders are cancelled?
- How many products are returned?
- Which product categories generate the most sales?

These questions demonstrate how SQL can be used not only for database management but also for business analysis and reporting.

## Testing

The project includes SQL tests to check data quality and business rules.

The tests cover:
- Duplicate customer emails
- Duplicate product codes
- Negative prices and stock quantities
- Invalid discounts and order quantities
- Invalid foreign key references
- Incorrect order dates
- Inactive customers, employees, and branches
- Completed order revenue calculations


## Project Goal

This project demonstrates practical SQL skills through the development of a relational database based on a realistic retail business scenario.

It focuses on database design, data integrity, business logic, automation, transaction management, and analytical queries.

**The project is developed as a practical SQL portfolio project for Data Analytics.**