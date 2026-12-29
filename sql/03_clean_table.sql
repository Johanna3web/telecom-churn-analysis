CREATE SCHEMA IF NOT EXISTS clean;

CREATE TABLE clean.customers AS
SELECT customer_id,
       gender,
       (senior_citizen = '1') AS senior_citizen,
       (partner = 'Yes') AS has_partner,
       (dependents = 'Yes') AS has_dependents,
       tenure::int AS tenure_months,
       CASE WHEN tenure::int <= 12 THEN '0-12 months'
            WHEN tenure::int <= 24 THEN '13-24 months'
            WHEN tenure::int <= 48 THEN '25-48 months'
            ELSE '49-72 months' END AS tenure_group,
       (phone_service = 'Yes') AS phone_service,
       multiple_lines,
       internet_service,
       online_security, online_backup, device_protection, tech_support,
       streaming_tv, streaming_movies,
       contract,
       (paperless_billing = 'Yes') AS paperless_billing,
       payment_method,
       monthly_charges::numeric(8,2) AS monthly_charges,
       NULLIF(trim(total_charges), '')::numeric(10,2) AS total_charges,
       (churn = 'Yes') AS churned
FROM raw.telco_churn;

ALTER TABLE clean.customers ADD PRIMARY KEY (customer_id);