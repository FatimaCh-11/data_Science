
---

## 🧾 Dataset Sources

| Dataset | Description | Source |
|----------|--------------|--------|
| **OpenAQ** | Real-time and historical PM2.5 concentration data (µg/m³) by location | [https://openaq.org/](https://openaq.org/) |
| **WHO Health Statistics** | Mortality rates and disease indicators by country and year | [https://www.who.int/data](https://www.who.int/data) |

---

## ⚙️ Step-by-Step Workflow

### **STEP 1 — Data Import**
- Imported OpenAQ, WHO Health, and WHO Pollution datasets using `pandas.read_csv()`.
- Verified successful loading with `DataFrame.info()` and `DataFrame.head()`.
- Combined WHO health and pollution data where necessary.

### **STEP 2 — Data Cleaning**
- Removed duplicate and irrelevant columns.
- Handled missing values with mean or forward fill (where logical).
- Standardized column names (e.g., `Country`, `Year`, `PM2.5`, `MortalityRate`).
- Verified clean dataset shape.

### **STEP 3 — Data Transformation**
- Extracted key variables: PM2.5 averages and mortality rates per country per year.
- Converted all numeric columns to proper data types.
- Normalized units for consistency (µg/m³ for PM2.5, per 100k for mortality).
- Merged datasets on `Country` and `Year`.

### **STEP 4 — Correlation Analysis**
- Calculated correlation between PM2.5 and mortality rate using `pandas.DataFrame.corr()`.
- Visualized correlation matrix using `matplotlib` or `seaborn`.
- Interpreted findings (e.g., “Higher PM2.5 levels correlate positively with higher mortality rates”).

---

## 📊 Key Results
- ✅ Data successfully merged for 100+ countries.
- 📈 Positive correlation observed between PM2.5 and mortality rate.
- 🌐 Clean dataset (`combined_cleaned.csv`) ready for visualization and policy insights.

---

## 🧠 Data Cleaning Decisions
| Issue | Action Taken | Reason |
|-------|---------------|--------|
| Missing PM2.5 values | Replaced with country-wise mean | To retain data continuity |
| Mixed country name formats | Standardized to ISO-like country names | For consistent merging |
| Duplicates | Removed | To avoid bias in aggregation |
| Outliers | Capped at 99th percentile | To reduce skew from abnormal readings |

---
