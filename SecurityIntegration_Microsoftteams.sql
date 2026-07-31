
SHOW GRANTS TO ROLE READER_ROLE;   -- what the role can access
SHOW GRANTS TO USER PRIYANKA;      -- confirm the user has the role




-------https://login.microsoftonline.com/<tenant-id>/adminconsent?client_id=5a840489-78db-4a42-8772-47be9d833efe

------------https://login.microsoftonline.com/<tenant-id>/adminconsent?client_id=bfdfa2a2-bce5-4aee-ad3d-41ef70eb5086


---https://login.microsoftonline.com/9373235a-d205-4602-9e86-9c9cf1240f36/adminconsent?client_id=5a840489-78db-4a42-8772-47be9d833efe


---https://login.microsoftonline.com/9373235a-d205-4602-9e86-9c9cf1240f36/adminconsent?client_id=bfdfa2a2-bce5-4aee-ad3d-41ef70eb5086


-- CREATE OR REPLACE SECURITY INTEGRATION entra_id_cortex_agents_integration
--     TYPE = EXTERNAL_OAUTH
--     ENABLED = TRUE
--     EXTERNAL_OAUTH_TYPE = AZURE
--     EXTERNAL_OAUTH_ISSUER = 'https://login.microsoftonline.com/<tenant-id>/v2.0'
--     EXTERNAL_OAUTH_JWS_KEYS_URL = 'https://login.microsoftonline.com/<tenant-id>/discovery/v2.0/keys'
--     EXTERNAL_OAUTH_AUDIENCE_LIST = ('5a840489-78db-4a42-8772-47be9d833efe')
--     EXTERNAL_OAUTH_TOKEN_USER_MAPPING_CLAIM = ('email', 'upn')
--     EXTERNAL_OAUTH_SNOWFLAKE_USER_MAPPING_ATTRIBUTE = 'email_address'
--     EXTERNAL_OAUTH_ANY_ROLE_MODE = 'ENABLE';



CREATE OR REPLACE SECURITY INTEGRATION entra_id_cortex_agents_integration
    TYPE = EXTERNAL_OAUTH
    ENABLED = TRUE
    EXTERNAL_OAUTH_TYPE = AZURE
    EXTERNAL_OAUTH_ISSUER = 'https://login.microsoftonline.com/9373235a-d205-4602-9e86-9c9cf1240f36/v2.0'---
    EXTERNAL_OAUTH_JWS_KEYS_URL = 'https://login.microsoftonline.com/9373235a-d205-4602-9e86-9c9cf1240f36/discovery/v2.0/keys'
    EXTERNAL_OAUTH_AUDIENCE_LIST = ('5a840489-78db-4a42-8772-47be9d833efe')
    EXTERNAL_OAUTH_TOKEN_USER_MAPPING_CLAIM = ('email', 'upn')
    EXTERNAL_OAUTH_SNOWFLAKE_USER_MAPPING_ATTRIBUTE = 'email_address'
    EXTERNAL_OAUTH_ANY_ROLE_MODE = 'ENABLE';


SHOW INTEGRATIONS;
desc SECURITY INTEGRATION entra_id_cortex_agents_integration;



------DROP USER Priyanka;


CREATE OR REPLACE  USER  Priyanka
    PASSWORD          = 'TempPassw0rd!Change'      -- temporary; they change it
    LOGIN_NAME        = 'Priyanka'
    DISPLAY_NAME      = 'Priyanka Pandey'
    EMAIL             = 'pndy36@gmail.com'
    MUST_CHANGE_PASSWORD = TRUE
    DEFAULT_ROLE      = READER_ROLE
    DEFAULT_WAREHOUSE = HEALTHCARE_WH;
    
GRANT ROLE READER_ROLE TO USER Priyanka;

SHOW INTEGRATIONS;




ALTER USER PRIYANKA SET EMAIL ='pndy36@gmail.com';---- 'priyanka@priyankapandey.onmicrosoft.com';---the same Azure email

DESCRIBE USER PRIYANKA;
USE ROLE ACCOUNTADMIN;
GRANT ROLE READER_ROLE TO ROLE PUBLIC;
describe user admin;




SHOW ROLES LIKE '%READER%';
SHOW GRANTS TO ROLE READER_ROLE;

---ALTER USER ADMIN SET EMAIL ='pndy36@gmail.com';---------- 'priyanka@priyankapandey.onmicrosoft.com';

---ALTER USER ADMIN SET EMAIL ='priyanka@priyankapandey.onmicrosoft.com';---------- 'priyanka@priyankapandey.onmicrosoft.com';
---ALTER USER ADMIN SET DEFAULT_ROLE = ACCOUNTADMIN;          -- a role that can use the agent
----ALTER USER ADMIN SET DEFAULT_WAREHOUSE = HEALTHCARE_WH;
---DESCRIBE USER admin;






------ALTER ACCOUNT
--------SET EXTERNAL_OAUTH_ADD_PRIVILEGED_ROLES_TO_BLOCKED_LIST = FALSE;


-- See your integrations first


-- Drop the Teams/Entra OAuth integration
DROP SECURITY INTEGRATION entra_id_cortex_agents_integration;

DESCRIBE USER admin;
DESCRIBE USER PRIYANKA;


-- 1. Confirm the agent exists
SHOW CORTEX AGENTS IN ACCOUNT;
Show configured accounts;