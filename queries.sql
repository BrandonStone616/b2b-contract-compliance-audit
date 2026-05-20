Financial Impact Analysis

SELECT 
    ca.account_name, 
    ct.minimum_agreed_volume, 
    ct.product_category,
    SUM(od.quantity_shipped) AS total_quantity_shipped,
    SUM((od.standard_msrp - ct.contracted_unit_price) * od.quantity_shipped) AS revenue_loss
FROM corporate_accounts AS ca
JOIN sales_orders AS so ON ca.account_id = so.account_id
JOIN order_details AS od ON so.order_id = od.order_id
JOIN contract_terms AS ct ON so.account_id = ct.account_id AND od.product_category = ct.product_category
GROUP BY ca.account_name, ct.product_category, ct.minimum_agreed_volume
HAVING SUM(od.quantity_shipped) < (ct.minimum_agreed_volume * 0.4)
AND SUM((od.quantity_shipped * od.standard_msrp) - (od.quantity_shipped * ct.contracted_unit_price) > 25000)
ORDER BY revenue_loss DESC;


High Velocity Accounts
SELECT 
    ca.account_name, 
    ct.product_category,
    ct.minimum_agreed_volume, 
    SUM(od.quantity_shipped) AS total_quantity_shipped
FROM corporate_accounts AS ca
JOIN sales_orders AS so ON ca.account_id = so.account_id
JOIN order_details AS od ON so.order_id = od.order_id
JOIN contract_terms AS ct ON so.account_id = ct.account_id AND od.product_category = ct.product_category
GROUP BY ca.account_name, ct.product_category, ct.minimum_agreed_volume
HAVING SUM(od.quantity_shipped) > (ct.minimum_agreed_volume * .05);
