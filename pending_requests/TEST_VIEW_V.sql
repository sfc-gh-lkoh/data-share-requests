-- =============================================================================
-- Request ID:  9b62297b-0d0d-42c6-8d44-d4b847c2e0ac
-- Consumer:    RV26177
-- Listing:     DATA_TO_CONSUMER_LISTING
-- Description: test
--
-- Column descriptions:
--   (none provided)
--
-- Status:      PENDING REVIEW
-- =============================================================================

CREATE OR REPLACE SECURE VIEW {{target_db}}.{{target_schema}}.TEST_VIEW_V AS
SELECT 1;

-- After approval, grant to the listing share:
-- GRANT SELECT ON VIEW {{target_db}}.{{target_schema}}.TEST_VIEW_V TO SHARE <share_name>;
