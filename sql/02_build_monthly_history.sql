-- Создание длинной истории клиента по месяцам.
-- Каждый клиент разворачивается в шесть строк:
-- по одной на каждый месяц истории платежей.
--
-- month_number:
-- 1 — апрель 2005 года;
-- 6 — сентябрь 2005 года.
--
-- months_from_latest:
-- 0 — наиболее недавний месяц (сентябрь 2005 года);
-- 5 — наиболее ранний доступный месяц (апрель 2005 года).

DROP TABLE IF EXISTS credit_card_monthly_history;

CREATE TABLE credit_card_monthly_history AS
SELECT
    id,
    1 AS month_number,
    '2005-04-01' AS report_date,
    5 AS months_from_latest,
    pay_6 AS pay_status,
    bill_amt6 AS bill_amt,
    pay_amt6 AS pay_amt
FROM raw_credit_cards

UNION ALL

SELECT
    id,
    2,
    '2005-05-01',
    4,
    pay_5,
    bill_amt5,
    pay_amt5
FROM raw_credit_cards

UNION ALL

SELECT
    id,
    3,
    '2005-06-01',
    3,
    pay_4,
    bill_amt4,
    pay_amt4
FROM raw_credit_cards

UNION ALL

SELECT
    id,
    4,
    '2005-07-01',
    2,
    pay_3,
    bill_amt3,
    pay_amt3
FROM raw_credit_cards

UNION ALL

SELECT
    id,
    5,
    '2005-08-01',
    1,
    pay_2,
    bill_amt2,
    pay_amt2
FROM raw_credit_cards

UNION ALL

SELECT
    id,
    6,
    '2005-09-01',
    0,
    pay_0,
    bill_amt1,
    pay_amt1
FROM raw_credit_cards;