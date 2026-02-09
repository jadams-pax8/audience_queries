--Updated Script
WITH all_partners AS (
    SELECT DISTINCT
        partner_id,
        partner_name,
        --partner_account_segmentation,
        partner_external_segment AS projected_segment,
        partner_sf_account_id,
        partner_billing_country
    FROM esdw.partner_master pm
    WHERE pm.partner_billing_country IN ('US','CA')
    AND pm.partner_account_segmentation IN ('A1', 'A2','A3')
    AND pm.first_date >= '2025-04-01'
    AND pm.product_sku not in (
        'MST-NCE-ICG-C100',
'MST-NCE-SN3-C100',
'MST-NCE-XIW-C100',
'MST-365-FA5-C100',
'MST-365-AS5-C100',
'MST-365-A5B-C100',
'MST-365-A5F-C100',
'MST-365-BUS-C100',
'MST-NCE-CTY-C100',
'MST-365-BNP-C100',
'MST-365-BPD-C100',
'MST-NCE-6U1-C100',
'MST-NCE-E4K-C100',
'MST-365-BSP-C100',
'MST-NCE-SBJ-C100',
'MST-NCE-BPN-C100',
'MST-NCE-103-C100',
'MST-365-EE3-C100',
'MST-NCE-WGO-C100',
'MST-365-E3N-C100',
'MST-NCE-YV0-C100',
'MST-NCE-0NP-C100',
'MST-NCE-I9U-C100',
'MST-NCE-M3E-C100',
'MST-365-EG4-C100',
'MST-NCE-105-C100',
'MST-365-EE5-C100',
'MST-NCE-EGZ-C100',
'MST-365-E5P-C100',
'MST-NCE-0CF-C100',
'MST-NCE-E5M-C100',
'MST-NCE-OKT-C100',
'MST-365-EF1-C100',
'MST-NCE-XIP-C100',
'MST-OFC-EFN-C100',
'MST-NCE-IBT-C100',
'MST-OFC-FG1-C100',
'MST-NCE-FGC-C100',
'MST-NCE-112-C100',
'MST-AOS-HIG-C100',
'MST-AOS-BYS-C100',
'MST-OFC-GCF-C100',
'MST-NCE-9OP-C100',
'MST-NCE-85O-C100',
'MST-NCE-9ES-C100',
'MST-NCE-FM4-C100',
'MST-NCE-VI1-C100',
'MST-NCE-2HH-C100',
'MST-OFC-MIS-C100',
'MST-NCE-290-C100',
'MST-OFC-E5S-C100',
'MST-OFC-E5F-A100',
'MST-OFC-A5U-C100',
'MST-OFC-WE5-A100',
'MST-OFC-W5N-C100',
'MST-NCE-OKO-C100',
'MST-NCE-Y8U-C100',
'MST-NCE-LKX-C100',
'MST-AOS-WG5-C100'
)
),
partner_products AS (
    SELECT
        ap.partner_id,
        ap.partner_name,
        ap.projected_segment,
        ap.partner_sf_account_id,
        ap.partner_billing_country
    FROM all_partners ap
    GROUP BY
        ap.partner_id,
        ap.partner_name,
        ap.projected_segment,
        ap.partner_sf_account_id,
        ap.partner_billing_country
),
dg_filtered AS (
    SELECT
        geography_alpha2_code,
        geography_country AS country,
        geography_pax8_region_abbr AS region
    FROM dwh.dim_geography
),
dp_filtered AS (
    SELECT
        partner_sf_account_id,
        partner_primary_contact,
        partner_billing_email AS primary_email,
        partner_website
    FROM esdw.dim_partner
    WHERE is_current = TRUE
),
final AS (
    SELECT
       *
    FROM partner_products pp
)
SELECT
    f.partner_id,
    f.partner_name as company,
    f.projected_segment,
    dp.partner_primary_contact,
    dp.primary_email,
    dp.partner_website,
    f.partner_sf_account_id,
    f.partner_billing_country,
    dg.country,
    dg.region
FROM final f
LEFT JOIN dg_filtered dg
    ON dg.geography_alpha2_code = f.partner_billing_country
LEFT JOIN dp_filtered dp
    ON f.partner_sf_account_id = dp.partner_sf_account_id
ORDER BY 
            dg.region, 
            f.partner_billing_country, 
            f.projected_segment, 
            f.partner_name
Limit 100