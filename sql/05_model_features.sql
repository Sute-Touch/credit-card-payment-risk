-- Создание витрины признаков для модели.
--
-- Витрина содержит по одному наблюдению на клиента train.csv.
-- Признаки рассчитываются на основе истории платежей,
-- выставленных счетов и платежей за шесть месяцев.
--
-- История охватывает апрель-сентябрь 2005 года.
-- Целевая переменная относится к следующему месяцу.
--
-- Признаки создаются только для обучающей выборки.
-- Тестовая выборка не используется.

DROP TABLE IF EXISTS model_features;

CREATE TABLE model_features AS
SELECT
    r.id,
    r.limit_bal,
    r.sex,
    r.education,
    r.marriage,
    r.age,
    r.pay_0 AS latest_pay_status,
    r.bill_amt1 AS latest_bill_amt,
    r.pay_amt1 AS latest_pay_amt,
    -- В raw_credit_cards целевая переменная хранится
    -- под именем default_payment_next_month.
    r.default_payment_next_month AS target,

    -- Количество месяцев с положительным кодом платёжного статуса
    SUM(
        CASE WHEN h.pay_status > 0 THEN 1 ELSE 0 END
    ) AS positive_pay_status_months,

    -- Максимальный положительный код платёжного статуса
    MAX(
        CASE
            WHEN h.pay_status > 0 THEN h.pay_status
            ELSE 0
        END
    ) AS max_positive_pay_status,

    -- Сумма выставленных счетов за шесть месяцев
    SUM(h.bill_amt) AS total_bill_amt,

    -- Сумма платежей за шесть месяцев
    SUM(h.pay_amt) AS total_pay_amt,

    -- Средний выставленный счёт за шесть месяцев
    ROUND(
        SUM(h.bill_amt) * 1.0 / COUNT(*),
        2
    ) AS avg_bill_amt,

    -- Средний платёж за шесть месяцев
    ROUND(
        SUM(h.pay_amt) * 1.0 / COUNT(*),
        2
    ) AS avg_pay_amt,

    -- Отношение суммы платежей к сумме счетов
    CASE
        WHEN SUM(h.bill_amt) = 0 THEN 0
        ELSE ROUND(
            SUM(h.pay_amt) * 1.0 / SUM(h.bill_amt),
            4
        )
    END AS pay_to_bill_ratio

FROM raw_credit_cards r
JOIN credit_card_monthly_history h
    ON r.id = h.id
GROUP BY
    r.id,
    r.limit_bal,
    r.sex,
    r.education,
    r.marriage,
    r.age,
    r.pay_0,
    r.bill_amt1,
    r.pay_amt1,
    r.default_payment_next_month;
