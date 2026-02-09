-- Pull active partner ids
with purchasing as (
SELECT DISTINCT
    pm.partner_id,
    pm.partner_name,
    -- dp.partner_billing_street,
    -- dp.partner_billing_city,
    -- dp.partner_billing_state,
    dp.partner_billing_country as country,
    -- dp.partner_billing_postal_code,
    pm.partner_account_segmentation,
    --pm.product_name,
    pm.partner_external_segment AS enlyft_segment,
    pm.partner_sf_account_id
    -- cr.email,
    -- cr.firstname,
    -- cr.lastname,
    -- cr.title,
    -- cr.account_website__c AS website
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
    pm.first_date between '2024-10-01' and '2024-12-01'
    AND pm.partner_billing_country = 'US'
    and pm.partner_account_segmentation in ('A1','A2','A3','A4')
ORDER BY
    pm.partner_account_segmentation,
    pm.partner_name
)

select
    p.partner_id,
    dc.contact_first_name,
    dc.contact_last_name,
    dc.contact_email,
    p.partner_name,
    p.partner_sf_account_id,
    p.country,
    p.partner_account_segmentation
from purchasing p
left join esdw.fact_contact fc on p.partner_sf_account_id = fc.fact_contact_account_id
left join esdw.dim_contact dc on fc.fact_contact_dim_contact_key = dc.contact_key
where dc.is_current is True
limit 100