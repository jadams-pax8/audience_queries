SELECT DISTINCT
    pm.partner_id,
    pm.partner_name,
    -- dp.partner_billing_street,
    -- dp.partner_billing_city,
    -- dp.partner_billing_state,
    dp.partner_billing_country as country,
    -- dp.partner_billing_postal_code,
    dp.partner_size,
    pm.partner_account_segmentation,
    --pm.product_name,
    --pm.partner_external_segment AS enlyft_segment,
    pm.partner_sf_account_id,
    pm.vendor_name,
    pm.product_name,
    pm.product_sku
    --pm.quantity,
    --pm.monthly_pax8_net_revenue_usd
FROM
    esdw.partner_master pm
-- LEFT JOIN
--     sf.contact cr
--     ON pm.partner_sf_account_id = cr.accountid
--     AND cr.marketing_contact__c = TRUE
--     AND cr.account_record_type_c__c = 'Partner Account'
LEFT JOIN
    esdw.dim_partner dp
    ON dp.partner_sf_account_id = pm.partner_sf_account_id
    AND dp.is_current = TRUE
WHERE
    --pm.first_date between '2024-10-01' and '2024-12-01'
    pm.partner_billing_country in ('US', 'CA')
    AND pm.product_sku in (
        'MST-NCE-COP-C100',
        'MST-NCE-CSU-C100',
        'MST-NCE-CPS-C100',
        'MST-NCE-OFJ-C100',
        'MST-NCE-8I1-C100'
    )
   -- and pm.partner_account_segmentation in ('A1','A2','A3','A4')
ORDER BY
    pm.partner_account_segmentation,
    pm.partner_name
limit 100