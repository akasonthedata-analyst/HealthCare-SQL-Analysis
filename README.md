<img width="1901" height="1029" alt="Screenshot (8)" src="https://github.com/user-attachments/assets/b8db20a8-e8b4-4de2-b894-0ad7d84e3d53" />
# 🏥 Healthcare Operations & Revenue Data Analysis (SQL & Tableau)

## 📊 Live Interactive Dashboard
👉 **[View Interactive Dashboard on Tableau Public](https://tableau.com)**

---

## 📌 Project Overview
This end-to-end data analytics project examines hospital appointment operations, patient demographics, insurance coverage, and revenue performance. Using **SQL** for relational data modeling, data cleaning, and exploratory analysis, and **Tableau Public** for executive visualization, the project uncovers key drivers of realized revenue and operational bottlenecks like appointment cancellations and no-shows.

---

## 🗂️ Repository Structure
* `Appointment Table.csv` — Raw appointment records, visit statuses, dates, and treatment costs.
* `Doctor Table.csv` — Physician records, departments, and medical specialties.
* `Patient Table.csv` — Patient demographics, age groups, cities, and insurance providers.
* `Healthcare_Analysis.sql` — Relational table joins, data cleaning/standardization, analytical views, and exploratory SQL queries.
* `README.md` — Project documentation, key business insights, and dashboard link.

---

## 🔍 Key Analytical Insights
1. **Appointment Completion & Attrition:** Across all scheduled visits, **72.00%** were successfully completed, while **14.00%** were canceled and **14.00%** resulted in no-shows—highlighting an opportunity to recover lost revenue through automated patient reminders.
2. **Top Revenue-Generating Specialties:** **Cardiology** led all medical specialties in total revenue (**$3,440**), followed by **Neurology ($1,510)** and **Oncology ($1,010)**.
3. **Monthly Revenue Trends:** Realized revenue peaked in **April ($6,110)**, showing strong spring patient volume compared to March and May.
4. **Patient Demographics & Insurance Mix:** **Medicare** coverage among **Young Adults (18–29)** generated the single largest demographic segment (**$2,035**), with strong overall contributions across **Cigna** and **UnitedHealth** policyholders.

---

## 🛠️ Tools & Technical Skills
* **SQL:** Relational schema design (`JOIN`s), data standardization (`CASE` statements), analytical views, and aggregations.
* **Tableau Public:** Dimension grouping (standardizing `Canceled`/`Cancelled` and `No Show`/`No-Show`), interactive dashboard actions, and visual storytelling.

---

## 🚀 How to Use This Project
1. Load `Appointment Table.csv`, `Doctor Table.csv`, and `Patient Table.csv` into your SQL database and run `Healthcare_Analysis.sql` to reproduce the analytical view and queries.
2. Open the **[Tableau Public Dashboard](https://public.tableau.com/app/profile/praise.nwaibe/viz/HealthCareOperationsRevenueAnalysis/HealthcareOperationsRevenueAnalysis/tableau.com)** and click on any specialty bar or appointment status to dynamically filter the metrics across the entire view.
