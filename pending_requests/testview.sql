-- =============================================================================
-- Request ID:  38a782a1-8eed-4509-9e19-55388b912c83
-- Consumer:    RV26177
-- Listing:     GZSUZ9OG5C
-- Description: test
--
-- Column descriptions:
--   CUSTOMER_ID - Unique customer identifier
--   FULL_NAME - Customer full name
--   COUNTRY - Customer country
--   SEGMENT - Customer segment (Enterprise, SMB, etc.)
--   TOTAL_REVENUE - Sum of completed transaction amounts
--   ORDER_COUNT - Number of completed orders
--   FIRST_ORDER - Date of first completed order
--   LAST_ORDER - Date of most recent completed order
--
-- Status:      PENDING REVIEW
-- =============================================================================

CREATE OR REPLACE SECURE VIEW {{target_db}}.{{target_schema}}.testview AS
-- Column descriptions:
-- CUSTOMER_ID - Unique customer identifier
-- FULL_NAME - Customer full name
-- COUNTRY - Customer country
-- SEGMENT - Customer segment (Enterprise, SMB, etc.)
-- TOTAL_REVENUE - Sum of completed transaction amounts
-- ORDER_COUNT - Number of completed orders
-- FIRST_ORDER - Date of first completed order
-- LAST_ORDER - Date of most recent completed order
SELECT 
    c.CUSTOMER_ID,
    c.FULL_NAME,
    c.COUNTRY,
    c.SEGMENT,
    SUM(t.TOTAL_AMOUNT) AS TOTAL_REVENUE,
    COUNT(t.TRANSACTION_ID) AS ORDER_COUNT,
    MIN(t.TXN_DATE) AS FIRST_ORDER,
    MAX(t.TXN_DATE) AS LAST_ORDER
FROM SHARED_DATA_DB.PUBLIC.CUSTOMERS c
JOIN SHARED_DATA_DB.PUBLIC.TRANSACTIONS t
    ON c.CUSTOMER_ID = t.CUSTOMER_ID
WHERE t.STATUS = 'completed'
GROUP BY 1, 2, 3, 4
HAVING TOTAL_REVENUE > 1000
ORDER BY TOTAL_REVENUE DESC;

-- After approval, grant to the listing share:
-- GRANT SELECT ON VIEW {{target_db}}.{{target_schema}}.testview TO SHARE <share_name>;
