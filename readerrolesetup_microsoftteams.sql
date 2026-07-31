-- ============================================================================
--  READER ROLE SETUP — for Cortex Agents (Healthcare + Finance) in Teams/MCP
-- ============================================================================
--  Creates a read-only role, grants exactly what the Cortex agents need,
--  and assigns it to a user. This is the GOVERNANCE layer: business users
--  query the agents through this restricted role, NOT through ACCOUNTADMIN.
--
--  RUN AS: ACCOUNTADMIN
--  Matches a real working setup with two agents: HEALTHCARE_AGENT + FINANCE_AGENT
-- ============================================================================

USE ROLE ACCOUNTADMIN;

-- ----------------------------------------------------------------------------
-- STEP 1 — Create the role
-- ----------------------------------------------------------------------------
CREATE or replace ROLE READER_ROLE
    COMMENT = 'Read-only role for querying Cortex agents via Teams / MCP';

-- ----------------------------------------------------------------------------
-- STEP 2 — Enable Cortex for the role  (ESSENTIAL — the #1 forgotten grant)
--   Without SNOWFLAKE.CORTEX_USER, no Cortex feature works at all.
-- ----------------------------------------------------------------------------
GRANT DATABASE ROLE SNOWFLAKE.CORTEX_USER TO ROLE READER_ROLE;

-- ============================================================================
--  HEALTHCARE AGENT
-- ============================================================================

-- STEP 3 — Compute
GRANT USAGE ON WAREHOUSE HEALTHCARE_WH TO ROLE READER_ROLE;

-- STEP 4 — Database + schemas
GRANT USAGE ON DATABASE HEALTHCARE_DB    TO ROLE READER_ROLE;
GRANT USAGE ON SCHEMA HEALTHCARE_DB.GOLD TO ROLE READER_ROLE;
GRANT USAGE ON SCHEMA HEALTHCARE_DB.RAW  TO ROLE READER_ROLE;

-- STEP 5 — The agent + its MCP server
GRANT USAGE ON CORTEX_AGENT        HEALTHCARE_DB.GOLD.HEALTHCARE_AGENT       TO ROLE READER_ROLE;
GRANT USAGE ON CORTEX_AGENT_SERVER HEALTHCARE_DB.GOLD.HEALTHCARE_MCP_SERVER  TO ROLE READER_ROLE;
GRANT USAGE ON CORTEX_AGENT_SERVER HEALTHCARE_DB.GOLD.MULTI_MCP_SERVER       TO ROLE READER_ROLE;

-- STEP 6 — The semantic view (the agent's brain: metrics + relationships)
GRANT SELECT ON SEMANTIC_VIEW HEALTHCARE_DB.GOLD.HEALTHCARE_SEMANTIC_VW TO ROLE READER_ROLE;

-- STEP 7 — The data tables the agent reads
GRANT SELECT ON TABLE HEALTHCARE_DB.RAW.PATIENT_ADMISSIONS TO ROLE READER_ROLE;
GRANT SELECT ON TABLE HEALTHCARE_DB.RAW.TREATMENT_RECORDS  TO ROLE READER_ROLE;
GRANT SELECT ON TABLE HEALTHCARE_DB.RAW.INSURANCE_CLAIMS   TO ROLE READER_ROLE;

-- STEP 8 — Audit-response table (agent logs its answers) + skill stage
GRANT INSERT, SELECT ON TABLE HEALTHCARE_DB.RAW.AUDIT_RESPONSE TO ROLE READER_ROLE;
GRANT READ ON STAGE HEALTHCARE_DB.GOLD.SKILL_STAGE            TO ROLE READER_ROLE;

-- ============================================================================
--  FINANCE AGENT  (second agent — same pattern, different database)
-- ============================================================================

GRANT USAGE ON WAREHOUSE SALES_WH TO ROLE READER_ROLE;
GRANT USAGE ON DATABASE SALES_DB  TO ROLE READER_ROLE;
GRANT USAGE ON SCHEMA SALES_DB.ANALYTICS TO ROLE READER_ROLE;
GRANT USAGE ON CORTEX_AGENT SALES_DB.ANALYTICS.FINANCE_AGENT TO ROLE READER_ROLE;
GRANT SELECT ON SEMANTIC_VIEW SALES_DB.ANALYTICS.FINANCE_SEMANTIC_VW  TO ROLE READER_ROLE;
GRANT SELECT ON TABLE SALES_DB.ANALYTICS.ORDERS TO ROLE READER_ROLE;





USE ROLE ACCOUNTADMIN;

-- HEALTHCARE agent + servers + semantic view

USE ROLE ACCOUNTADMIN;

-- HEALTHCARE agent + semantic view
GRANT USAGE ON AGENT HEALTHCARE_DB.GOLD.HEALTHCARE_AGENT TO ROLE READER_ROLE;
GRANT SELECT ON SEMANTIC VIEW HEALTHCARE_DB.GOLD.HEALTHCARE_SEMANTIC_VW TO ROLE READER_ROLE;

-- FINANCE agent + semantic view
GRANT USAGE ON AGENT SALES_DB.ANALYTICS.FINANCE_AGENT TO ROLE READER_ROLE;
GRANT SELECT ON SEMANTIC VIEW SALES_DB.ANALYTICS.FINANCE_SEMANTIC_VW TO ROLE READER_ROLE;
-- ============================================================================
--  ASSIGN THE ROLE TO THE USER
-- ============================================================================
GRANT ROLE READER_ROLE TO USER ADMIN;
GRANT ROLE READER_ROLE TO USER PRIYANKA;
ALTER USER PRIYANKA SET DEFAULT_ROLE = READER_ROLE;
ALTER USER PRIYANKA SET DEFAULT_SECONDARY_ROLES = ('ALL');

-- ============================================================================
--  VERIFY
-- ============================================================================
SHOW GRANTS TO ROLE READER_ROLE;   -- what the role can access
SHOW GRANTS TO USER PRIYANKA;      -- confirm the user has the role

-- ============================================================================
--  KEY TEACHING POINTS
-- ============================================================================
--  1. SNOWFLAKE.CORTEX_USER is REQUIRED for any Cortex use. Forget it and the
--     agent silently fails — this is the most common mistake.
--  2. A Cortex agent needs FOUR things granted: the AGENT (USAGE), the SEMANTIC
--     VIEW (SELECT), the DATA tables (SELECT), and a WAREHOUSE (USAGE).
--  3. The role needs NO grant on the Teams security integration — that handles
--     login at the account level, separately from data access.
--  4. Governance: business users get READER_ROLE (read-only). They query the
--     agent without ever touching ACCOUNTADMIN.
--  5. One role can serve MULTIPLE agents (here: Healthcare + Finance) — just
--     repeat the agent + semantic view + data + warehouse grants per agent.
-- ============================================================================


USE ROLE ACCOUNTADMIN;
SHOW AGENTS IN ACCOUNT;