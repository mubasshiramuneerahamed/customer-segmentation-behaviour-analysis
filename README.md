# Customer Segmentation and Behaviour Analysis

**Tools:** Python | Pandas | SQL | MySQL | Scikit-learn | Seaborn | Matplotlib

## 1. Project Overview

This project analyses customer demographics, purchasing behaviour, spending patterns, and marketing campaign responses using the Customer Personality Analysis dataset.

The objective is to identify meaningful customer segments, understand the factors associated with customer spending, and derive actionable business recommendations that can support customer targeting and marketing strategies.

## 2. Business Objectives

- Analyse customer demographics and purchasing behaviour.
- Identify spending and purchasing patterns across customer groups.
- Segment customers based on their purchasing frequency and spending behaviour.
- Examine relationships between customer characteristics and spending.
- Evaluate customer responses to marketing campaigns.
- Translate analytical findings into business recommendations.

## 3. Dataset

The project uses the Customer Personality Analysis dataset, containing 2,240 customer records.

The dataset includes:
- Customer demographics, including age, education, and marital status.
- Household information, including children at home.
- Product spending across multiple categories.
- Purchasing channels, including web, catalogue, and store purchases.
- Marketing campaign acceptance and response information.

## 4. Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data analysis and preprocessing |
| Pandas | Data cleaning and manipulation |
| Matplotlib | Data visualisation |
| Seaborn | Statistical visualisation |
| Scikit-learn | Customer segmentation using K-Means |
| MySQL | SQL-based data analysis |
| Jupyter Notebook | Analysis environment |

## 5. Project Methodology

### A. Data Cleaning and Preparation
- Inspected dataset structure, missing values, and duplicate records.
- Created additional features such as Age, Total Spending, Total Purchases, and Total Children.
- Investigated unusual age and income values.
- Preserved original data while creating cleaned analytical columns.
- Prepared the dataset for exploratory analysis and segmentation.

### B. Exploratory Data Analysis
- Analysed customer demographics and household characteristics.
- Examined spending across product categories.
- Investigated purchasing patterns across different channels.
- Analysed marketing campaign acceptance and response rates.
- Compared customer spending across demographic groups.

### C. Customer Segmentation

Applied K-Means clustering using standardised customer features.

Two segmentation approaches were explored:

**1. Demographic and Campaign-Based Segmentation**

Used income, spending, age, number of children, and campaign acceptance to identify four customer groups.

**2. Purchase Behaviour-Based Segmentation**

Used total purchases and total spending to identify two customer groups:

- Low-Frequency, Low-Spending Customers
- High-Frequency, High-Spending Customers

Compared different cluster counts using Silhouette Score, Davies-Bouldin Index, and Calinski-Harabasz Score.

### D. Statistical Analysis

Applied statistical techniques to investigate relationships and differences in customer behaviour:

- Pearson correlation to examine linear association between income and spending.
- Spearman correlation to examine monotonic association.
- Mann-Whitney U test to compare income distributions between purchase-based segments.
- Kruskal-Wallis test to compare spending distributions across demographic and campaign-based clusters.
- Dunn's post-hoc test with Bonferroni correction for pairwise comparisons.

### E. SQL Analysis

Imported the prepared customer dataset into MySQL and performed:

- Filtering and sorting customer records.
- Aggregation using GROUP BY.
- Customer segment comparisons.
- Subqueries and Common Table Expressions.
- Window functions.
- JOIN operations.
- Business-focused queries to investigate customer spending, purchasing behaviour, and campaign acceptance.

## 6. Key Findings

- Income showed a moderate positive Pearson correlation with total spending (r = 0.6676).
- The purchase-based segmentation identified two distinct customer groups.
- High-Frequency, High-Spending Customers represented approximately 47.14% of customers but contributed approximately 88.46% of total spending.
- This group had an average spending of 1,136.79, compared with 132.21 for the Low-Frequency, Low-Spending group.
- The high-value, campaign-responsive group in the four-cluster model had the highest latest campaign response rate at 54.33%.
- Statistical tests identified significant differences in customer income and spending distributions across the groups examined.

## 7. Business Recommendations

- **Customer Retention:** Develop loyalty programmes and personalised offers for high-frequency, high-spending customers.
- **Customer Engagement:** Test targeted campaigns and affordable product bundles to encourage purchases among low-frequency customers.
- **Campaign Optimisation:** Prioritise customer groups with stronger campaign response patterns when designing targeted marketing campaigns.
- **Product Strategy:** Use product-category spending patterns to inform promotions and product recommendations.
- **Customer Targeting:** Use customer segments to support differentiated marketing strategies rather than applying the same approach to every customer.

## 8. Limitations

- K-Means clustering results depend on selected features, scaling, and the chosen number of clusters.
- The four-cluster demographic and campaign-based model showed moderate-to-weak separation, so its segments should be treated as exploratory.
- The purchase-based model produced clearer separation using its selected features, but this does not establish that the groups will remain stable over time.
- Correlation and statistical significance do not establish causation.
- The dataset does not provide profit margins or marketing costs, so profitability and campaign return on investment cannot be determined.

## 9. Project Structure

```text
Customer_Segmentation_Analysis/
│
├── datasets/
│   └── marketing_campaign.csv
│
├── notebooks/
│   └── customer_analysis.ipynb
│
├── sql/
│   └── customer_analysis_queries.sql
│
├── visualizations/
│   ├── 1.Customer Income vs Total Spending.png
│   ├── 2.Customer Spending Across Age Groups.png
│   └── ... (19 visualization files)
│
├── outputs/
│   └── sql_query_results/
│       ├── business_insights.csv
│       ├── campaign_analysis.csv
│       └── customer_segment_summary.csv
│
├── requirements.txt
├── .gitignore
└── README.md
```

**Note:** Virtual environment files, temporary exports, and other unnecessary local files are excluded from version control using .gitignore.

**Note:** Temporary CSV exports were created during the MySQL data import process to preserve records containing missing values and ensure all 2,240 customer records were imported successfully. These files are retained locally for reference but excluded from the GitHub repository.

## 10. Conclusion

This project demonstrates the use of Python, statistical analysis, machine learning techniques, data visualisation, and SQL to investigate customer behaviour.

The analysis identifies customer groups with different purchasing patterns and spending levels, providing insights that can support customer retention, targeted marketing, and engagement strategies.