# Портфолио проектов Яндекс Практикума

Учебные проекты, выполненные в ходе обучения на Яндекс Практикуме: исследовательский анализ данных,
статистика, визуализация, SQL, машинное обучение.

Каждый проект лежит в отдельной папке и содержит собственный README с постановкой задачи,
описанием данных и выводами.

## Проекты

| Проект | Задача | Инструменты |
|---|---|---|
| [bank-churn](bank-churn/) | **Дипломный проект.** Прогноз оттока клиентов банка (Recall 0.82, ROC-AUC 0.95), ежедневный конвейер прогнозов в ClickHouse и дашборд для отдела удержания — [живой дашборд](https://datalens.yandex/va0jnvtwmja4e) ↗ | scikit-learn, PySpark, Apache Airflow, ClickHouse, DataLens |
| [yandex-books-clickhouse](yandex-books-clickhouse/) | Ad hoc-анализ Яндекс Книг: 11 вопросов продакт-менеджера о чтении и прослушивании, проверка гипотез про платформы и обновления | SQL (ClickHouse), pandas |
| [moscow-restaurants](moscow-restaurants/) | Исследовательский анализ рынка общественного питания Москвы: категории, география, сетевые форматы, цены и рейтинги | pandas, seaborn, matplotlib, phik |
| [gym-churn](gym-churn/) | Прогноз оттока клиентов сети фитнес-центров, сегментация клиентской базы и рекомендации по удержанию | pandas, scikit-learn (Random Forest, K-Means), seaborn, matplotlib |
| [product-analytics-dashboard](product-analytics-dashboard/) | Дашборд по сервису доставки еды в Саранске (май — июнь 2021): DAU, конверсия, средний чек, удержание и LTV ресторанов, с аналитической запиской — [живой дашборд](https://datalens.yandex/1fw4wty8do7yl?tab=mW) ↗ | Yandex DataLens, PostgreSQL |

Репозиторий пополняется по мере прохождения курса.

---

**Автор:** [Марина Комкова](https://github.com/marina-komkova)
