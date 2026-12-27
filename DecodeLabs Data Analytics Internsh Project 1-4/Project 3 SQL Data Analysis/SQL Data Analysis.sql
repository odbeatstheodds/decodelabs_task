-- Business Question (BQ01): How many orders were recorded?
-- Objective(OBJ): Determine how orders across all statuses.
SELECT DISTINCT COUNT(OrderID) AS Total_Order
FROM dbo.DecodeLabs_P3

--BQ02:How many orders are recorded across statues?
--OBJ:Determine total orders in each statuses.
SELECT OrderStatus,
COUNT (OrderStatus) AS Order_Count
FROM dbo.DecodeLabs_P3
GROUP BY OrderStatus
ORDER BY Order_Count DESC

--BQ03:What is the order value? (Total per Order Status & Products)
--OBJ:To determine the order value of all orders, average order value and each order status.
--TOTAL ORDER VALUE
SELECT 
SUM(TotalPrice) AS Total_Order_Value
FROM dbo.DecodeLabs_P3

--AVERAGE ORDER VALUE
SELECT
AVG(TotalPrice) AS Average_Order_Value
FROM dbo.DecodeLabs_P3

--TOTAL ORDER VALUE PER ORDER STATUS
SELECT OrderStatus,
SUM(TotalPrice) AS Total_Order_Value
FROM dbo.DecodeLabs_P3
GROUP BY OrderStatus
ORDER BY Total_Order_Value DESC

--TOTAL ORDER VALUE PER PRODUCT
SELECT Product,
SUM(TotalPrice) AS Product_Order_Value
FROM dbo.DecodeLabs_P3
GROUP BY Product
ORDER BY Product_Order_Value DESC


--BQ04:What is the order volume? (Total, average, per product & pe order status)
--OBJ:To determine the quantity of products across all orders.
--TOTAL ORDER VOLUME
SELECT 
SUM(Quantity) AS Total_Order_Volume
FROM dbo.DecodeLabs_P3

--AVERAGE ORDER VOLUME
SELECT
AVG(Quantity) AS Average_Order_Volume
FROM dbo.DecodeLabs_P3

--TOTAL ORDER VOLUME PER PRODUCT
SELECT Product,
SUM(Quantity) AS Total_Order_Volume
FROM dbo.DecodeLabs_P3
GROUP BY Product
ORDER BY Total_Order_Volume DESC

--TOTAL ORDER VOLUME PER ORDER STATUS
SELECT OrderStatus,
SUM(Quantity) AS Total_Order_Volume
FROM dbo.DecodeLabs_P3
GROUP BY OrderStatus
ORDER BY Total_Order_Volume DESC

--BQ05:Which product has the highest and least unit price?
--OBJ:Determine product pricing

--MAXIMUM UNIT PRICES
SELECT Product,
MAX(UnitPrice) AS Max_UnitPrice_Per_Product
FROM dbo.DecodeLabs_P3
GROUP BY Product
ORDER BY Max_UnitPrice_Per_Product DESC

--MINIMUM UNIT PRICES
SELECT Product,
MIN(UnitPrice) AS Min_UnitPrice_Per_Product
FROM dbo.DecodeLabs_P3
GROUP BY Product
ORDER BY Min_UnitPrice_Per_Product DESC

--BQ06:What are the TOP most valuable orders?
--OBJ:To determine the orders with exceptional values.

--SHIPPED ORDERS
SELECT TOP 20 *
FROM dbo.DecodeLabs_P3
WHERE OrderStatus = 'Shipped'
ORDER BY TotalPrice DESC
--DELIVERED ORDERS
SELECT TOP 20 *
FROM dbo.DecodeLabs_P3
WHERE OrderStatus = 'Delivered'
ORDER BY TotalPrice DESC
--PENDING ORDERS
SELECT TOP 20 *
FROM dbo.DecodeLabs_P3
WHERE OrderStatus = 'Pending'
ORDER BY TotalPrice DESC
--RETURNED ORDERS
SELECT TOP 20 *
FROM dbo.DecodeLabs_P3
WHERE OrderStatus = 'Returned'
ORDER BY TotalPrice DESC
--CANCELLED ORDERS
SELECT TOP 20 *
FROM dbo.DecodeLabs_P3
WHERE OrderStatus = 'Cancelled'
ORDER BY TotalPrice DESC

--BQ07:What payment method generates the highest order value?
--OBJ:To determine customers' top payment method preference.

--PAYMENT METHOD COUNT
SELECT PaymentMethod,
COUNT(PaymentMethod) AS PaymentMethod_Count
FROM dbo.DecodeLabs_P3
GROUP BY PaymentMethod
ORDER BY PaymentMethod_Count DESC

--PAYMENT METHOD ORDER VALUE
SELECT PaymentMethod,
SUM(TotalPrice) AS PaymentMethod_Order_Value
FROM dbo.DecodeLabs_P3
GROUP BY PaymentMethod
ORDER BY PaymentMethod_Order_Value DESC

--BQ08:What referral sources contributes most to order count and value?
--OBJ:Determine what referral sources marketing should build on.
--REFERRAL SOURCE COUNT
SELECT ReferralSource,
COUNT(ReferralSource) AS Referral_Count
FROM dbo.DecodeLabs_P3
GROUP BY ReferralSource
ORDER BY Referral_Count DESC

--REFERRAL SOURCE ORDER VALUE
SELECT ReferralSource,
SUM(TotalPrice) AS ReferralSource_Order_Value
FROM dbo.DecodeLabs_P3
GROUP BY ReferralSource
ORDER BY ReferralSource_Order_Value DESC

--BQ09:What Coupon code was used most & which generated the most order value?
--OBJ:To determine Customers' use of promo and discount performance

--COUPON CODE COUNT
SELECT CouponCode,
COUNT(CouponCode) AS CouponCode_Count
FROM dbo.DecodeLabs_P3
GROUP BY CouponCode
ORDER BY CouponCode_Count DESC

--COUPON CODE ORDER VALUE
SELECT CouponCode,
SUM(TotalPrice) AS CouponCode_Order_Value
FROM dbo.DecodeLabs_P3
GROUP BY CouponCode
ORDER BY CouponCode_Order_Value DESC

--BQ10:What orders are unusual (TotalPrice > Upper fence)
--OBJ:To determine outliers in the orders 
--NOTE: Upper fence = 3327.19

SELECT *
FROM dbo.DecodeLabs_P3
WHERE TotalPrice > 3327.19
ORDER BY TotalPrice DESC

