-- Создание витрины метрик платёжного поведения по месяцам.
--
-- Витрина разбивает наблюдения клиент-месяц по значениям
-- pay_status и months_from_latest.
--
-- Положительный pay_status означает задержку платежа.
-- Значения -2 и -1 обычно трактуют как отсутствие потребления
-- и полную оплату соответственно.
-- Значение 0 означает использование револьверного кредита.
-- В таблице переменных UCI эти коды отдельно не расшифрованы.
--
-- Метрика не является банковским delinquency rate:
-- она рассчитывается по числу клиентов, а не по балансу
-- или статусу счёта на отчётную дату.
--
-- Источник: описание набора UCI
-- Default of Credit Card Clients.

DROP TABLE IF EXISTS pay_status_metrics;

CREATE TABLE pay_status_metrics AS
SELECT
    month_number,
    report_date,
    months_from_latest,
    pay_status,
    COUNT(*) AS clients,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (
            PARTITION BY month_number
        ),
        2
    ) AS share_of_month_pct
FROM credit_card_monthly_history
GROUP BY
    month_number,
    report_date,
    months_from_latest,
    pay_status;
