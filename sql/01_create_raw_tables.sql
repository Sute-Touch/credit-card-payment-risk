-- Создание исходной таблицы и календаря месяцев.
-- Источник периода истории платежей: UCI Machine Learning Repository,
-- Default of Credit Card Clients.
-- История охватывает апрель-сентябрь 2005 года.
-- Данные в raw_credit_cards загружаются Python из train.csv.

DROP TABLE IF EXISTS raw_credit_cards;
DROP TABLE IF EXISTS calendar_months;

CREATE TABLE raw_credit_cards (
    id INTEGER PRIMARY KEY,
    limit_bal INTEGER NOT NULL,
    sex INTEGER NOT NULL,
    education INTEGER NOT NULL,
    marriage INTEGER NOT NULL,
    age INTEGER NOT NULL,
    pay_0 INTEGER NOT NULL,
    pay_2 INTEGER NOT NULL,
    pay_3 INTEGER NOT NULL,
    pay_4 INTEGER NOT NULL,
    pay_5 INTEGER NOT NULL,
    pay_6 INTEGER NOT NULL,
    bill_amt1 INTEGER NOT NULL,
    bill_amt2 INTEGER NOT NULL,
    bill_amt3 INTEGER NOT NULL,
    bill_amt4 INTEGER NOT NULL,
    bill_amt5 INTEGER NOT NULL,
    bill_amt6 INTEGER NOT NULL,
    pay_amt1 INTEGER NOT NULL,
    pay_amt2 INTEGER NOT NULL,
    pay_amt3 INTEGER NOT NULL,
    pay_amt4 INTEGER NOT NULL,
    pay_amt5 INTEGER NOT NULL,
    pay_amt6 INTEGER NOT NULL,
    default_payment_next_month INTEGER NOT NULL
);

CREATE TABLE calendar_months (
    month_number INTEGER PRIMARY KEY,
    month_name TEXT NOT NULL,
    report_date TEXT NOT NULL
);

INSERT INTO calendar_months
VALUES
    (1, 'Апрель 2005', '2005-04-01'),
    (2, 'Май 2005', '2005-05-01'),
    (3, 'Июнь 2005', '2005-06-01'),
    (4, 'Июль 2005', '2005-07-01'),
    (5, 'Август 2005', '2005-08-01'),
    (6, 'Сентябрь 2005', '2005-09-01');