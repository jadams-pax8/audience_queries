WITH ptns AS (
select
    distinct
    pm.partner_id,
    pm.partner_name,
    pm.partner_sf_account_id,
    pm.partner_account_segmentation,
    p.partner_billing_street,
    p.partner_billing_city,
    p.partner_billing_street,
    p.partner_billing_country,
    p.partner_billing_postal_code,
    p.partner_primary_contact,
    p.partner_website as partner_website,
    p.partner_billing_email
from
    esdw.partner_master pm
left join
    esdw.dim_partner p using (partner_id)
where
    pm.product_sku ilike '%MST%'
and 
    pm.partner_billing_country in ('CA')
and
    first_date >= current_date - interval'2 months'
 
)
SELECT
    ptns.partner_id,
    ptns.partner_sf_account_id as ptn_accountid,
    o.createddate::date AS oppty_created_date,
    o.id as oppty_id,
    o.stagename
FROM
    ptns
JOIN sf.opportunity o ON o.accountid = ptns.partner_sf_account_id
WHERE
    o.recordtypeid in ('0122L000000eWTVQA2')
LIMIT 200;