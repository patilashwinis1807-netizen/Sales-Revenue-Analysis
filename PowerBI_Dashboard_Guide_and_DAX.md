# Power BI Dashboard Setup

1. Open Power BI Desktop.
2. Select Get Data > Text/CSV and import `sales_dataset.csv`.
3. Confirm `Order_Date` is Date and numeric columns are Decimal Number / Whole Number.
4. Create the following measures (Modeling > New measure).

```DAX
Total Sales = SUM(sales_dataset[Sales])
Total Profit = SUM(sales_dataset[Profit])
Total Orders = DISTINCTCOUNT(sales_dataset[Order_ID])
Total Customers = DISTINCTCOUNT(sales_dataset[Customer_ID])
Average Order Value = DIVIDE([Total Sales], [Total Orders])
Profit Margin = DIVIDE([Total Profit], [Total Sales])
Total Quantity = SUM(sales_dataset[Quantity])
```

## Suggested dashboard layout
- KPI cards: Total Sales, Total Profit, Total Orders, Total Customers, Average Order Value, Profit Margin.
- Line chart: Axis = Year_Month; Values = Total Sales.
- Clustered bar chart: Axis = Product; Values = Total Sales.
- Donut chart: Legend = Region; Values = Total Sales.
- Bar chart: Axis = Category; Values = Total Profit.
- Slicers: Year, Region, Category.

Save your finished dashboard as `Sales_Revenue_Analysis.pbix`.
