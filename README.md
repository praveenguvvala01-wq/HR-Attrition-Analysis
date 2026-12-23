# HR Attrition Analysis: why are employees leaving?

![Excel dashboard](images/excel_dashboard.png)

**Tools:** SQL (SQLite), Excel (COUNTIFS, charts)

## Data
IBM HR Analytics Employee Attrition dataset: 1,470 employees. It is a fictional dataset created by IBM data scientists. File: `data/hr_attrition.csv`.

## How I did it
1. Loaded the CSV into SQLite (`load.sql`).
2. Calculated the overall attrition rate.
3. Compared attrition by overtime, department, job role, income band and years at the company (`queries.sql`).
4. Built an Excel dashboard. The `Summary` sheet uses COUNTIFS formulas on the `Data` sheet, and the charts read from `Summary`.

## Findings
- 237 of 1,470 employees left (16.1%).
- Overtime: 30.5% attrition against 10.4% without it.
- Sales Representatives have the highest rate (39.8%).
- Monthly income under 3,000: 28.6%, against 8.9% at 10,000 or more.
- First two years at the company: 29.8%.

## Recommendations
- Review overtime levels, starting with the roles that have high attrition.
- Strengthen support for new joiners in their first two years.
- Check entry-level pay against the market.

## Limitations
These are associations, not proof of cause. Factors such as pay, role and tenure overlap, and the data is fictional.

## Run it
```
sqlite3 hr.db
.read load.sql
.read queries.sql
```

## Query results
![overall](images/overall.png)

![by_overtime](images/by_overtime.png)

![by_department](images/by_department.png)

![by_job_role](images/by_job_role.png)

![by_income_band](images/by_income_band.png)

![by_tenure](images/by_tenure.png)


Author: Praveen Guvvala


Aspiring Data Analyst | SQL, Excel, Power BI

