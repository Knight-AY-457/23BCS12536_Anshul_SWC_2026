SELECT 7 as month,COUNT(DISTINCT(u1.user_id)) 
as monthly_active_users
FROM 
user_actions as u1
INNER JOIN 
user_actions as u2
ON u1.user_id=u2.user_id
WHERE u1.event_date<u2.event_date
and (EXTRACT(month from u1.event_date)='6' and EXTRACT(month from u2.event_date)='7');