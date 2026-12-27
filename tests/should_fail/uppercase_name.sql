-- expect: chk_account_name_lower_case
-- test: checks that the new account name is unique

BEGIN;
INSERT INTO accounts (account_name, account_type, institution_name, current_balance, credit_limit, opened_date, is_active)
VALUES ('Secondary_checking_account', 'checking', 'capital_third', 300, NULL, '2026-11-12', true);
ROLLBACK;