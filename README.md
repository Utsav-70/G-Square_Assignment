# Housing Index Missing Values Project

## What this does

I had to fill missing housing index values across 6 cities using linear extrapolation. When a value is missing, I:
1. Find the most recent available value before that month
2. Look back 6 months to get another reference point
3. Calculate the missing value using: `recent_value + ((recent_value - old_value) / 6) * months_gap`

## Files included

Main files:
- `complete_sql_solution.sql` - SQL solution with all calculations
- `sql_solution_results.csv` - Final results table with all gaps filled
- `dataset.csv` - Original data showing missing values
- `README.md` - This file

The data

6 cities (Boston, Chicago, LA, Miami, NYC, San Francisco) from May 2023 to April 2025. Out of 144 data points, 122 were actual values and 22 were missing.

How to run

SQL solution:
```bash
sqlite3 test.db < complete_sql_solution.sql
```

The results are already available in `sql_solution_results.csv`.

Results

Successfully filled all 22 missing values. The output is in `sql_solution_results.csv` with format: city_code, month, final_index_value.

Submission files

Key files for this assignment:
1. `complete_sql_solution.sql` - Main solution
2. `sql_solution_results.csv` - Required output table
3. `dataset.csv` - Original problem data
4. `README.md` - This documentation 