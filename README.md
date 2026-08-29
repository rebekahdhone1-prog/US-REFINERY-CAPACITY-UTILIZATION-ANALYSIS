# U.S. Refinery Capacity & Utilization Analysis

## Project Overview

This project analyzes U.S. refinery capacity and refinery utilization to understand:

- Total refinery capacity and its regional distribution
- Refinery capacity across PADD regions and states
- Historical refinery utilization trends
- Periods of unusually low refinery utilization
- Estimated unused refinery capacity over time
- Refinery operating patterns and potential disruption periods

The project combines **Python, SQL Server, and Power BI** to demonstrate an end-to-end data analytics workflow — from data cleaning and exploration to SQL analysis and interactive dashboarding.

---

## Business Problem

Refinery operators and energy analysts need to understand how efficiently available refining capacity is being utilized and where excess capacity exists.

This project addresses the following business questions:

1. How much refinery capacity is represented in the dataset?
2. Which PADD regions have the highest refinery capacity?
3. Which states have the largest refinery capacity?
4. How has U.S. refinery utilization changed over time?
5. Which periods experienced unusually low utilization?
6. How much refinery capacity remained unused during different periods?
7. Are there periods that may indicate operational disruption or weaker refinery activity?

---

## Tools & Technologies

- **Python** — data cleaning, exploratory data analysis, statistical analysis
- **Pandas** — data manipulation and aggregation
- **Matplotlib** — exploratory visualization
- **SQL Server / SSMS** — data storage, transformation, analysis, and views
- **Power BI** — interactive dashboard and business visualization
- **Jupyter Notebook** — Python-based analysis

---

## Data Preparation & Python Analysis

The Python workflow included:

### Refinery Capacity Data

- Loaded refinery capacity data from Excel
- Inspected dataset shape, columns, data types, missing values, and duplicates
- Filtered records for **Total Operable Capacity**
- Selected relevant refinery-level fields
- Standardized column names
- Filtered the dataset to atmospheric crude distillation capacity measured in barrels per calendar day
- Analyzed refinery capacity by state and PADD
- Identified the largest refineries by capacity
- Exported the cleaned refinery capacity dataset for further analysis

### Refinery Utilization Data

- Loaded weekly refinery utilization data from Excel
- Cleaned and converted dates and numeric fields
- Checked missing values and duplicates
- Analyzed utilization statistics including:
  - Mean
  - Median
  - Standard deviation
- Identified periods with the lowest and highest utilization
- Created a low-utilization indicator using a statistical threshold
- Calculated estimated unused refinery capacity:

`Unused Capacity = Operable Capacity × (1 - Utilization / 100)`

- Aggregated utilization data to monthly level for additional analysis
- Created exploratory visualizations of refinery utilization over time

---

## SQL Analysis

The cleaned data was loaded into SQL Server and analyzed using SQL queries.

Key SQL analyses include:

- Total refinery capacity
- Capacity by state
- Top 10 refineries by capacity
- Capacity by PADD
- Number of refinery sites by state
- Average refinery capacity by state
- States with more than five refinery sites
- Ranking refineries by capacity
- Historical refinery utilization analysis
- Lowest utilization periods
- Low-utilization periods below 70%
- Highest estimated unused capacity periods
- Average utilization by year
- Average unused capacity by year

### SQL Views

Several reusable SQL views were created to support the Power BI dashboard:

- `vw_RefineryCapacitySummary`
- `vw_UtilizationAnalysis`
- `vw_TotalRefineryCapacity`
- `vw_LowUtilizationAnalysis`

The utilization analysis view also classifies utilization periods into:

- **Significant**
- **Moderate**
- **Normal**

based on utilization thresholds.

---

## Power BI Dashboard

The Power BI dashboard provides an interactive summary of refinery capacity and utilization.

## Power BI Dashboard

![U.S. Refinery Capacity & Utilization Dashboard](refinery_dashboard.png)


### Key Dashboard Components

#### KPI Cards
- Total Refinery Capacity
- Refinery Sites Represented
- Average Refinery Utilization
- Average Unused Capacity

#### Visualizations

**U.S. Refinery Utilisation Trend**  
Shows historical refinery utilization and helps identify changes and periods of lower utilization.

**Refinery Capacity by PADD**  
Compares refinery capacity across the five PADD regions and highlights regional concentration of refining capacity.

**Average Unused Refinery Capacity Over Time**  
Shows how estimated unused refinery capacity changes over time.

---

## Key Insights

The analysis helps highlight several important patterns:

- Refinery capacity is concentrated unevenly across PADD regions.
- Refinery utilization generally remains at relatively high levels but shows periods of significant declines.
- Historical utilization trends can reveal periods of weaker refinery operations.
- Unused capacity varies over time and can increase substantially during lower-utilization periods.
- Regional capacity differences provide useful context when evaluating refinery operations and capacity availability.

---

## Project Workflow

```text
Raw Excel Data
      ↓
Python Data Cleaning & EDA
      ↓
Cleaned Datasets
      ↓
SQL Server
      ↓
SQL Analysis & Views
      ↓
Power BI
      ↓
Interactive Refinery Analytics Dashboard
