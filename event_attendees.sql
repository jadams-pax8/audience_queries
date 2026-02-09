with attendees as (
select 
pm.leadid,
pm.program as event_name,
pm.membershipdate as added_date,
pm.statusname,
p.name,
p.channel,
l.contact_recordtype_name__c,
l.sfdcaccountid
from marketo.program_members pm
join marketo.programs p on p.id = pm.programid
join marketo.leads l on l.id = pm.leadid
where p.channel in ('Tradeshow')
    and statusname in ('Attended')
    and membershipdate BETWEEN '01-01-2024' and '09-01-2025' -- Jan 2024 - Now
order by membershipdate::date asc, event_name
limit 100
),

partners as (
select 
*
from (
select
    dp.partner_key,
    dp.partner_id,
    dp.partner_uuid,
    dp.partner_name,
    dp.partner_segment,
    dp.partner_potential_segment,
    dp.partner_industry,
    dp.partner_billing_country,
    dp.partner_revenue_tier_description as voyager_tier,
    dp.partner_created_date,
    att.partner_attr_name,
    att.partner_attr_value
from dwh.dim_partner dp
join dwh.dim_partner_attribute att on dp.partner_uuid = att.partner_uuid
where 
    partner_is_test = false 
    and is_current = true
    and partner_is_deleted IS FALSE
) pivot (
  max(partner_attr_value)
  for partner_attr_name in
  ('salesforce_account_id', 'salesforce_cam_user_id')
))

select
a.*,
partner_key,
partner_id,
partner_uuid
from attendees a
left join partners p on p.salesforce_account_id = a.sfdcaccountid
where exists (
    select 1 from attendees att where att.leadid = a.leadid
)