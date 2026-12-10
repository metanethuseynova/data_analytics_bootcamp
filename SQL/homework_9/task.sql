
USE RetailSalesTrainingDB;
GO

-- ==========================================
-- 1. SELF-CONTAINED SUBQUERY
-- Orta qiymətdən baha olan məhsullar
-- ==========================================

SELECT
    p.productname,
    p.unitprice
FROM Production.Products p
WHERE p.unitprice > (
    SELECT AVG(unitprice)
    FROM Production.Products
);


-- ==========================================
-- 2. SUBQUERY WITH SOME / ANY
-- Sifarisde en az bir mehsulun qiymeti 50-den yuxaridir
-- ==========================================

SELECT
    c.companyname,
    o.orderid
FROM Sales.Customers c
INNER JOIN Sales.Orders o
    ON c.custid = o.custid
WHERE 50 < ANY (
    SELECT p.unitprice
    FROM Sales.OrderDetails od
    INNER JOIN Production.Products p
        ON od.productid = p.productid
    WHERE od.orderid = o.orderid
);


-- ==========================================
-- 3. SUBQUERY WITH ALL
-- Butun diger mehsullardan ucuz olan mehsullar
-- ==========================================

SELECT
    p1.productname,
    p1.unitprice
FROM Production.Products p1
WHERE p1.unitprice < ALL (
    SELECT p2.unitprice
    FROM Production.Products p2
    WHERE p2.productid <> p1.productid
);


-- ==========================================
-- 4. CORRELATED SUBQUERY
-- Her musterinin son sifaris tarixi
-- ==========================================

SELECT
    c.companyname,
    o.orderid,
    o.orderdate
FROM Sales.Customers c
INNER JOIN Sales.Orders o
    ON c.custid = o.custid
WHERE o.orderdate = (
    SELECT MAX(o1.orderdate)
    FROM Sales.Orders o1
    WHERE o1.custid = c.custid
);


-- ==========================================
-- 5. EXISTS
-- Heç bir sifarisde istifade olunmayan mehsullar
-- ==========================================

SELECT
    p.productname
FROM Production.Products p
WHERE NOT EXISTS (
    SELECT 1
    FROM Sales.OrderDetails od
    WHERE od.productid = p.productid
);
