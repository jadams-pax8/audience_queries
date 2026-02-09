WITH academy AS (
    SELECT DISTINCT 
        u.*, 
        par.*, 
        e.*, 
        dc.*
    FROM
        esdw.dim_e8_users u
    LEFT JOIN
        dwh.dim_partner par 
          ON par.partner_uuid = u.e8_user_partner_guid  
         AND par.is_current IS TRUE
    LEFT JOIN
        dwh.fact_course_enrollment e 
          ON u.e8_user_id = e.user_id  
    LEFT JOIN
        dwh.dim_course dc 
          ON dc.course_key = e.course_key
         AND dc.is_current IS TRUE
    WHERE
        par.partner_id IS NOT NULL
      AND u.is_current IS TRUE
)
SELECT *
FROM academy
LIMIT 5;

SELECT 
    first_date,
    partner_id,
    partner_sf_account_id,
    partner_name,
    partner_external_segment,
    partner_account_segmentation,
    partner_billing_country,
    product_id,
    product_name,
    product_sku,
    product_stax_category,
    product_msft_cloud_category,
    product_sales_category,
    vendor_margin_type,
    vendor_name,
    is_sos,
    is_msft_nce,
    is_pax8_proserv,
    is_prorate,
    term_in_months,	
    quantity,
    monthly_pax8_net_revenue_usd AS nmrr_usd
FROM 
    esdw.partner_master pm
WHERE 
    first_date BETWEEN '2024-01-01' AND '2024-12-01'
    and partner_billing_country in ('US','CA')
    and is_prorate is false
order by first_date,partner_id,partner_billing_country,vendor_name,product_name;


select * from esdw.partner_master pm 
limit 5

WITH academy AS (
    -- Build a dataset of current users along with their associated partner info,
    -- course enrollments, and course details.
    SELECT DISTINCT
         u.e8_user_partner_guid,  -- Key to join with partner_master
         u.e8_user_id,
         par.partner_id AS par_partner_id,
         par.partner_name AS par_partner_name,
         -- You could also include additional columns from course enrollments or courses if needed:
         e.course_key,
         dc.course_name
    FROM esdw.dim_e8_users u
    LEFT JOIN dwh.dim_partner par 
         ON par.partner_uuid = u.e8_user_partner_guid  
         AND par.is_current IS TRUE
    LEFT JOIN dwh.fact_course_enrollment e 
         ON u.e8_user_id = e.user_id  
    LEFT JOIN dwh.dim_course dc 
         ON dc.course_key = e.course_key
         AND dc.is_current IS TRUE
    WHERE par.partner_id IS NOT NULL
      AND u.is_current IS TRUE
)
SELECT 
    -- Columns from partner_master (the main partner-level details)
    pm.first_date,
    pm.partner_id,
    pm.partner_sf_account_id,
    pm.partner_name,
    pm.partner_external_segment,
    pm.partner_account_segmentation,
    pm.partner_billing_country,
    pm.product_id,
    pm.product_name,
    pm.product_sku,
    pm.product_stax_category,
    pm.product_msft_cloud_category,
    pm.product_sales_category,
    pm.vendor_margin_type,
    pm.vendor_name,
    pm.is_sos,
    pm.is_msft_nce,
    pm.is_pax8_proserv,
    pm.is_prorate,
    pm.term_in_months,	
    pm.quantity,
    pm.monthly_pax8_net_revenue_usd AS nmrr_usd,
    -- Optionally, you can also return some columns from the academy data
    a.e8_user_id,
    a.e8_user_partner_guid
FROM esdw.partner_master pm
-- Join academy to incorporate course/user-level info
left JOIN academy a
    ON a.e8_user_partner_guid = pm.partner_guid
WHERE 
    pm.first_date BETWEEN '2024-01-01' AND '2024-12-01'
    AND pm.partner_billing_country IN ('US', 'CA')
    AND pm.is_prorate IS FALSE
ORDER BY 
    pm.first_date,
    pm.partner_id,
    pm.partner_billing_country,
    pm.vendor_name,
    pm.product_name
LIMIT 5;


SELECT 
    pm.first_date as transaction_month,
    dp.partner_created_date as signed_date,
    dp.partner_id,
    dp.partner_sf_account_id,
    dp.partner_name,
    dp.partner_external_segment,
    dp.partner_account_segmentation,
    dp.partner_billing_country,
    pm.product_id,
    pm.product_name,
    pm.product_sku,
    pm.product_stax_category,
    pm.product_msft_cloud_category,
    pm.product_sales_category,
    pm.vendor_margin_type,
    pm.vendor_name,
    pm.is_sos,
    pm.is_msft_nce,
    pm.is_pax8_proserv,
    pm.is_prorate,
    pm.term_in_months,	
    pm.quantity,
    pm.monthly_pax8_net_revenue_usd AS nmrr_usd,
    CASE 
        WHEN pm.product_sku IN (
            'SEA-SUP-MEM-C100', 'PX8-ACA-CT1-C100', 'PX8-ACA-CT2-C100',
            'PX8-ACA-CT3-C100', 'PX8-ACA-C1T-C100', 'SEA-PRO-SCG-A100',
            'SEA-SUP-DIS-C100', 'PX8-ACA-CTO-C100', 'PX8-ACA-T2O-C100',
            'PX8-ACA-T3O-C100', 'SEA-SUP-DIR-C100', 'SEA-SUP-FIN-C100',
            'SEA-SUP-FIN-C101', 'SEA-SUP-FIN-C102', 'SEA-PRO-SCG-C100',
            'SEA-PRO-SAL-C100', 'SEA-PRO-COA-A100', 'PX8-ACA-OT4-C100',
            'PX8-ACA-T1C-C100', 'PX8-ACA-T2C-C100', 'PX8-ACA-T3C-C100',
            'PX8-ACA-T4C-C100', 'SEA-SUP-DIE-C100',
            'SEA-SUP-SUR-A100', 'SEA-SUP-AFC-A100',
            'SEA-SUP-AFC-A101', 'SEA-SUP-AFC-A102', 'SEA-SUP-COA-C100',
            'SEA-SUP-COA-C101', 'SEA-SUP-COA-C102', 'SEA-SUP-CMT-A100',
            'SEA-SUP-CMN-A100', 'SEA-SUP-MNT-A100', 'SEA-SUP-VAC-A101',
            'SEA-SUP-VAC-A102', 'SEA-SUP-VAC-A103', 'SEA-SUP-VAC-A104',
            'SEA-SUP-VCC-C100', 'SEA-SUP-VCC-C101', 'SEA-SUP-VCC-C103',
            'SEA-SUP-VCC-C104', 'PX8-ACA-VAL-C100', 'PX8-ACA-VCO-C100',
            'PX8-ACA-VTT-C100', 'PX8-ACA-VT4-C100',
            'SEA-SUP-LCM-A100', 'SEA-SUP-OMA-A100', 'SEA-SUP-OMG-A100',
            'SEA-SUP-OMT-A100',
            'SEA-SUP-SOT-C100',
            'SEA-SUP-OPM-C100'
        ) THEN 'Academy Coaching'
        WHEN pm.product_sku IN (
            'PX8-COL-COL-C100', 'PX8-COL-EXP-C100', 'PX8-ACD-SPG-C100'
        ) THEN 'Academy PG'
        WHEN pm.product_sku IN (
            'PX8-COL-SF2-C100', 'PX8-COL-AZR-C100', 'PX8-COL-GTM-C100',
            'PX8-COL-LEG-C100', 'PX8-COL-M36-C100', 'PX8-COL-SMF-C100',
            'PX8-COL-SEC-C100', 'PX8-COL-PJM-C100', 'PX8-COL-ONB-C100',
            'PX8-COL-FIN-C100', 'PX8-COL-MIS-C100', 'PX8-ACA-ABP-C100',
            'PX8-ACA-SZE-C100', 'PX8-ACA-MSS-C100', 'PX8-COL-POW-C100',
            'PX8-COL-SPC-C100', 'PX8-COL-OPS-C100', 'PX8-COL-MPA-C100',
            'PX8-COL-MPC-C100', 'PX8-COL-ASM-C100', 'PX8-ACA-MAR-C100',
            'PX8-ACA-SAL-C100', 'PX8-ACA-LFF-C100', 'PX8-ACA-RSL-C100',
            'PX8-ACA-UST-C100', 'PX8-ACA-SEE-C100', 'PX8-ACA-PFH-C100',
            'PX8-ACA-CCD-C100', 'PX8-ACA-FSC-C100', 'PX8-ACA-AMM-C100',
            'PX8-ACD-FSM-C100', 'PX8-ACA-OND-C100', 'PX8-ACA-EUS-C100',
            'PX8-ACA-MSP-C100', 'PX8-ACA-MST-C100', 'PX8-ACA-CSU-C100',
            'PX8-ACA-CS1-C100', 'PX8-ACA-CSV-C100',
            'PX8-ACA-CT4-C100'
        ) THEN 'Academy ILC'
        ELSE 'Not Academy Sku'
    END AS academy_sku_type
FROM 
    esdw.partner_master pm
JOIN esdw.dim_partner dp 
    ON dp.partner_sf_account_id = pm.partner_sf_account_id
    AND dp.partner_created_date >= '2024-01-01'
WHERE 
    pm.first_date BETWEEN '2024-01-01' AND '2024-12-01'
    AND dp.partner_billing_country IN ('US','CA')
    AND pm.is_prorate IS false
    AND dp.partner_account_segmentation IS NOT NULL
ORDER BY 
    pm.first_date,
    dp.partner_id,
    dp.partner_billing_country,
    pm.vendor_name,
    pm.product_name;


select * from esdw.dim_partner dp 
where is_current is true
limit 5

        
