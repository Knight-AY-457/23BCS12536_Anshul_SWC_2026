SELECT SUM(X.payment) as payment_count FROM
(SELECT COUNT(T2.amount)-1 as payment
FROM transactions AS T1
INNER JOIN
transactions AS T2
ON
T1.merchant_id=T2.merchant_id
AND T1.credit_card_id=T2.credit_card_id
AND T1.amount=T2.amount
AND T1.transaction_timestamp<T2.transaction_timestamp
WHERE EXTRACT(minute from T2.transaction_timestamp)-
EXTRACT(minute from T1.transaction_timestamp)<=10 
GROUP BY T2.amount) AS X