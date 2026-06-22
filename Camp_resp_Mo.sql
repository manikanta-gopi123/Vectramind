SELECT a.mobile_no,a.status,b.from_number,b.profile_name,b.msg_type,b.msg_content AS reply FROM wa_message_cdr_bkp a
INNER JOIN 
wa_mo_message_bkp b
ON a.phone_number_id = b.phone_number_id
WHERE 
a.mobile_no IN (b.from_number) AND
a.camp_id IN (SELECT id FROM wa_campaign_sms WHERE account_phone_id=57 AND sent_time BETWEEN '2025-10-01 00:00:000' AND '2025-10-31 23:59:000')  AND a.phone_number_id='443593872181677' AND  b.received_time BETWEEN '2025-10-01 00:00:000' AND '2025-10-31 23:59:000'

UNION ALL

SELECT a.mobile_no,a.status,b.from_number,b.profile_name,b.msg_type,b.msg_content AS reply FROM wa_message_cdr_bkp a
INNER JOIN 
wa_mo_message b
ON a.phone_number_id = b.phone_number_id
WHERE 
a.mobile_no IN (b.from_number) AND
a.camp_id=2894 AND a.phone_number_id='443593872181677' AND  b.received_time BETWEEN '2025-07-25 00:00:000' AND '2025-06-16 23:59:000';

SELECT * FROM wa_campaign_sms WHERE account_phone_id=57 AND sent_time BETWEEN '2025-10-01 00:00:000' AND '2025-10-31 23:59:000'

SELECT * FROM `wa_account_phone` WHERE phone_number_id='443593872181677'