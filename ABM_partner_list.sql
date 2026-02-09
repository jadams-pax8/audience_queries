SELECT DISTINCT
    partner_id,
    partner_name,
    partner_account_segmentation,
    partner_external_segment AS enlyft_segment,
    partner_sf_account_id,
    partner_billing_country,
    product_name,
    product_sku,
    product_stax_category,
    vendor_name,
    sum(pm.quantity) as quantity,
    sum(pm.total_pax8_net_revenue) as nmrr
FROM
    esdw.partner_master pm
WHERE
    partner_account_segmentation != partner_external_segment
    AND partner_external_segment = 'A1'
    AND first_date between '2024-1-01' and '2025-2-28'
    AND partner_billing_country in ('US','CA')
GROUP BY
1,2,3,4,5,6,7,8,9,10
ORDER BY quantity desc