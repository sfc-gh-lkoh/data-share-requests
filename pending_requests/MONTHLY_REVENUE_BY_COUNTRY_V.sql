-- =============================================================================
-- Request ID:  909e3862-f2cf-4e68-b67e-8a4e0af33a42
-- Consumer:    RV26177
-- Listing:     DATA_TO_CONSUMER_LISTING
-- Description: test
--
-- Column descriptions:
--   (none provided)
--
-- Status:      PENDING REVIEW
-- =============================================================================

CREATE OR REPLACE SECURE VIEW {{target_db}}.{{target_schema}}.MONTHLY_REVENUE_BY_COUNTRY_V AS
-- Column descriptions:
-- MONTH: First day of the calendar month (YYYY-MM-DD)
-- COUNTRY: Consumer country from the customer profile
-- REVENUE: Sum of TOTAL_AMOUNT for COMPLETED transactions
-- TRANSACTION_COUNT: Number of completed transactions
SELECT DATE_TRUNC('month', t.TXN_DATE) AS MONTH, c.COUNTRY, SUM(t.TOTAL_AMOUNT) AS REVENUE, COUNT(*) AS TRANSACTION_COUNT FROM PROVIDER_DATA_DB.PUBLIC.TRANSACTIONS t JOIN PROVIDER_DATA_DB.PUBLIC.CUSTOMERS c ON c.CUSTOMER_ID = t.CUSTOMER_ID WHERE t.STATUS = 'COMPLETED' GROUP BY 1, 2 ORDER BY 1, 3 DESC;

-- After approval, grant to the listing share:
-- GRANT SELECT ON VIEW {{target_db}}.{{target_schema}}.MONTHLY_REVENUE_BY_COUNTRY_V TO SHARE <share_name>;
