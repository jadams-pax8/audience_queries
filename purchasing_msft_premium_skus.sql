SELECT DISTINCT
    pm.partner_id,
    pm.first_date,
    pm.partner_name,
    dp.partner_billing_state,
    dp.partner_billing_country as country,
    dp.partner_size,
    pm.partner_account_segmentation,
    pm.product_name,
    pm.partner_sf_account_id,
    pm.vendor_name,
    pm.product_name,
    pm.product_sku
FROM
    esdw.partner_master pm
LEFT JOIN
    esdw.dim_partner dp 
    ON dp.partner_sf_account_id = pm.partner_sf_account_id
    AND dp.is_current = TRUE
WHERE
    pm.first_date >= DATEADD(MONTH, -1, CURRENT_DATE)
    pm.partner_billing_country in ('US', 'CA')
    AND pm.product_sku in (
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
ORDER BY
    pm.partner_account_segmentation,
    pm.partner_name
limit 100