-- Создание витрины месячных когорт наблюдений.
--
-- Когорта определяется месяцем наблюдения в доступной истории.
-- Классический vintage-анализ по дате выдачи кредита невозможен,
-- поскольку в исходном наборе нет даты выдачи.
--
-- clients_with_positive_pay_status — число клиентов с положительным
-- кодом платёжного статуса в данном месяце.
--
-- share_positive_pay_status_pct — доля таких клиентов в когорте.
--
-- Метрика не является банковским delinquency rate:
-- она не рассчитывается по балансу или статусу счёта
-- на отчётную дату.
--
-- report_date хранится в формате ISO 8601: YYYY-MM-DD.
-- Такой формат корректно сортируется лексикографически
-- и используется для JOIN с calendar_months.
--
-- Значения -2 и -1 обычно трактуют как отсутствие потребления
-- и полную оплату соответственно; 0 — использование револьверного
-- кредита. Положительные значения 1-9 отражают месяцы задержки.
-- В таблице переменных UCI коды -2 и 0 отдельно не расшифрованы.
--
-- Источник: описание набора UCI
-- Default of Credit Card Clients.

DROP TABLE IF EXISTS monthly_delinquency_cohorts;

CREATE TABLE monthly_delinquency_cohorts AS
SELECT
    month_number,
    report_date,
    months_from_latest,
    COUNT(*) AS clients,
    SUM(
        CASE WHEN pay_status > 0 THEN 1 ELSE 0 END
    ) AS clients_with_positive_pay_status,
    ROUND(
        100.0 * SUM(
            CASE WHEN pay_status > 0 THEN 1 ELSE 0 END
        ) / COUNT(*),
        2
    ) AS share_positive_pay_status_pct
FROM credit_card_monthly_history
GROUP BY
    month_number,
    report_date,
    months_from_latest;