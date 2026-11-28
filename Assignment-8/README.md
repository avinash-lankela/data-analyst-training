


# Assignment 8 – SQL Aggregations & Business Metrics

## Project Overview

This project focuses on analyzing retail customer data using PostgreSQL aggregate functions, grouping techniques, conditional logic, and business metrics.

The objective is to transform raw customer records into meaningful business insights that support management reporting, customer segmentation, and data-driven decision-making.

## Business Scenario

As a junior data analyst at a retail company, I was assigned to analyze customer demographics, membership distribution, geographical trends, and age patterns using SQL.

The analysis helps management understand customer behaviour and identify important customer segments.

## Tools and Technologies

- PostgreSQL 18
- pgAdmin 4
- Visual Studio Code
- GitHub
- SQL

## Database Information

- **Database:** retail_company
- **Table:** customers
- **Total Records:** 20
- **Total Queries Executed:** 29

### Columns Used

| Column | Data Type | Description |
|---|---|---|
| customer_id | INTEGER | Unique customer identifier |
| first_name | VARCHAR | Customer first name |
| last_name | VARCHAR | Customer last name |
| age | INTEGER | Customer age |
| city | VARCHAR | Customer city |
| state | VARCHAR | Customer state |
| membership | VARCHAR | Customer membership tier |

## SQL Concepts Practiced

- COUNT()
- AVG()
- MIN()
- MAX()
- ROUND()
- GROUP BY
- WHERE
- HAVING
- CASE
- COALESCE()
- Conditional Aggregation
- Subqueries
- ORDER BY
- LIMIT
- NULL Value Handling
- Multiple Column Grouping

## Assignment Sections

| Section | Topic | Queries | Status |
|---|---|---:|---|
| Part A | Basic Aggregation | 8 | Completed |
| Part B | GROUP BY | 7 | Completed |
| Part C | HAVING | 4 | Completed |
| Part D | CASE and Conditional Aggregation | 5 | Completed |
| Part E | Business Challenges | 5 | Completed |
| **Total** | | **29** | **Completed** |

## Part A – Basic Aggregation

Used aggregate functions to calculate total customers, average age, minimum and maximum ages, missing city information, and membership-specific metrics.

### Results

| Metric | Result |
|---|---:|
| Total Customers | 20 |
| Average Customer Age | 34 years |
| Youngest Customer | 23 years |
| Oldest Customer | 50 years |
| Customers with City | 19 |
| Customers without City | 1 |
| Gold Members | 9 |
| Platinum Members | 4 |
| Average Age of Gold Members | 31.89 years |

## Part B – GROUP BY

Used GROUP BY to analyze customers based on state, city, membership tier, and age demographics.

### Membership Distribution

| Membership | Customers | Percentage | Average Age |
|---|---:|---:|---:|
| Gold | 9 | 45% | 31.89 |
| Silver | 7 | 35% | 34.29 |
| Platinum | 4 | 20% | 38.25 |
| **Total** | **20** | **100%** | **34.00** |

Gold is the most popular membership tier, while Platinum members have the highest average age.

### Geographical Distribution

- Total unique states: 14
- Total unique known cities: 16
- Customers with missing city information: 1

The following six states share the highest customer count:

| State | Customers |
|---|---:|
| Delhi | 2 |
| Gujarat | 2 |
| Maharashtra | 2 |
| Tamil Nadu | 2 |
| Telangana | 2 |
| Texas | 2 |

No individual state dominates the customer base.

## Part C – HAVING

Used HAVING to filter aggregated results based on customer counts and average ages.

### Key Results

- No state contains more than two customers.
- Gold and Silver membership tiers have at least five customers.
- Seven known cities have an average customer age above 35.
- Four states satisfy both the minimum customer count and average age conditions.

### States with Average Age Above 30 and at Least Two Customers

| State | Customers | Average Age |
|---|---:|---:|
| Tamil Nadu | 2 | 36.00 |
| Gujarat | 2 | 34.50 |
| Texas | 2 | 32.50 |
| Delhi | 2 | 30.50 |

## Part D – CASE and Conditional Aggregation

Used CASE expressions to create customer age categories, assign membership status labels, and calculate multiple business metrics in a single query.

### Customer Age Segmentation

| Age Group | Age Range | Customers | Percentage |
|---|---|---:|---:|
| Young Adult | Under 30 | 7 | 35% |
| Adult | 30–45 | 11 | 55% |
| Senior Customer | Above 45 | 2 | 10% |

Adults aged 30–45 represent the largest customer segment.

### Alternative Age Bands

| Age Band | Customers | Percentage |
|---|---:|---:|
| Under 30 | 7 | 35% |
| 30 to 40 | 9 | 45% |
| Over 40 | 4 | 20% |

### Membership Status Summary

| Membership | Business Status | Customers |
|---|---|---:|
| Gold | Premium | 9 |
| Silver | Standard | 7 |
| Platinum | VIP | 4 |

## Part E – Business Challenges

Applied aggregation, conditional aggregation, subqueries, sorting, and filtering to generate management-level business reports.

### Top Three States

| State | Customers |
|---|---:|
| Delhi | 2 |
| Gujarat | 2 |
| Maharashtra | 2 |

Six states share the highest customer count. Alphabetical sorting was used as a secondary sorting condition to select three states consistently.

### Membership Tiers Above Overall Average Age

| Membership | Average Age |
|---|---:|
| Platinum | 38.25 |
| Silver | 34.29 |

The overall average customer age is 34 years.

### Cities with Highest Customer Concentration

| City | Customers |
|---|---:|
| Chennai | 2 |
| Delhi | 2 |
| Hyderabad | 2 |

These three cities collectively represent 30% of the total customer base.

## Management Summary

| Business Metric | Result |
|---|---:|
| Total Customers | 20 |
| Average Age | 34.00 |
| Youngest Customer | 23 |
| Oldest Customer | 50 |
| Gold Members | 9 |
| Silver Members | 7 |
| Platinum Members | 4 |

The management summary was generated using a single SQL query containing aggregate functions and conditional aggregation.

## Key Business Findings

- Gold membership is the most popular tier, representing 45% of customers.
- Gold and Silver members together account for 80% of the customer base.
- Platinum members have the highest average age of 38.25 years.
- Adults aged 30–45 represent 55% of all customers.
- The average customer age is 34 years.
- Customer ages range from 23 to 50 years.
- 95% of customer records contain non-NULL city information.
- Customers are distributed across 14 states and 16 known cities.
- Chennai, Delhi, and Hyderabad have the highest city-level customer counts.
- No state contains more than two customers.

## Data Validation

The query results were validated using the following checks:

- Membership counts: 9 + 7 + 4 = 20.
- Age group counts: 7 + 11 + 2 = 20.
- City information: 19 + 1 = 20.
- State-level customer counts match the total customer count.
- The management summary returns exactly one row.
- NULL values are handled explicitly.
- Age category boundaries do not overlap.
- Business metrics are calculated dynamically without hardcoding results.
- All 29 queries were executed and their outputs reviewed in PostgreSQL.

## Challenges Faced and Solutions

### Missing City Information

Some customer records contained NULL city values.

**Solution:** Used COALESCE() to display missing city information as Unknown City without modifying the original database.

### Filtering Aggregated Results

Filtering grouped records requires a different approach from filtering individual customer records.

**Solution:** Used WHERE for individual records and HAVING for aggregated groups.

### Identical Customer Counts

Multiple states shared the same customer count.

**Solution:** Used alphabetical sorting as a secondary sorting condition to produce consistent top-three results.

### pgAdmin Performance Issues

Experienced pgAdmin performance issues while running the Intel version on an Apple Silicon Mac.

**Solution:** Installed the native ARM64 version of pgAdmin to continue executing SQL queries.

## Learning Outcomes

Through this assignment, I learned how to:

- Convert raw customer data into meaningful business insights.
- Apply SQL aggregate functions.
- Group customer records using single and multiple columns.
- Understand the difference between WHERE and HAVING.
- Create customer categories using CASE expressions.
- Perform conditional aggregation.
- Use subqueries for dynamic comparisons.
- Handle missing data effectively.
- Validate SQL query results.
- Generate customer management reports.
- Document analytical projects using Markdown and GitHub.

## Project Limitations

- The dataset contains only 20 customer records.
- Some geographical groups contain only one customer.
- One customer record contains missing city information.
- The available data does not contain sales or revenue information.

Therefore, the findings describe the available dataset and should not be generalized to a larger customer population without additional data.

## Repository Structure

    Assignment-8/
    ├── assignment_8.sql
    ├── README.md
    └── screenshots/
        ├── A1.png
        ├── B11.png
        ├── C19.png
        ├── D21.png
        └── E4.png

## How to Run the SQL Queries

1. Open PostgreSQL using pgAdmin 4.
2. Connect to the retail_company database.
3. Verify that the customers table from Assignment 7 exists.
4. Open the assignment_8.sql file.
5. Execute each SQL query individually.
6. Review and validate the generated results.

## Query Execution Screenshots

### Part A – Basic Aggregation

![Total Customers](screenshots/A1.png)

### Part B – GROUP BY

![Membership Distribution](screenshots/B11.png)

### Part C – HAVING

![HAVING Clause](screenshots/C19.png)

### Part D – CASE and Conditional Aggregation

![Customer Age Groups](screenshots/D21.png)

### Part E – Management Summary

![Management Summary](screenshots/E4.png)

## References

- [PostgreSQL Aggregate Functions](https://www.postgresql.org/docs/current/functions-aggregate.html)
- [PostgreSQL Table Expressions](https://www.postgresql.org/docs/18/queries-table-expressions.html)

## Conclusion

This assignment demonstrates the practical application of SQL aggregation, customer segmentation, geographical analysis, conditional aggregation, and business intelligence reporting using PostgreSQL.

All 29 SQL queries were successfully executed and validated. The results provide meaningful insights into customer demographics, membership preferences, and geographical distribution within the available dataset.

---

**Assignment Status:** Completed

**SQL Queries Completed:** 29/29
