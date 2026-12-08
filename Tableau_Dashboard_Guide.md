# Tableau Dashboard Setup

1. Open Tableau Public or Tableau Desktop.
2. Connect to `sales_dataset.csv` (Text File).
3. Verify `Order_Date` is a Date and Sales, Profit, Quantity are numeric.
4. Create these calculated fields:

**Total Sales**
```text
SUM([Sales])
```
**Total Profit**
```text
SUM([Profit])
```
**Total Orders**
```text
COUNTD([Order_ID])
```
**Total Customers**
```text
COUNTD([Customer_ID])
```
**Average Order Value**
```text
SUM([Sales]) / COUNTD([Order_ID])
```
**Profit Margin**
```text
SUM([Profit]) / SUM([Sales])
```

## Suggested dashboard
- KPI tiles: Total Sales, Total Profit, Total Orders, Total Customers, Profit Margin.
- Monthly trend: Columns = `Year_Month`, Rows = `SUM(Sales)`, Marks = Line.
- Product performance: Rows = Product, Columns = SUM(Sales), Marks = Bar.
- Regional sales: Region vs SUM(Sales), Marks = Map if geographic roles are recognized, otherwise Bar.
- Category profitability: Category vs SUM(Profit).
- Add filters for Year, Region, Category.
5. Save to Tableau Public or export as a packaged workbook `.twbx` if using Tableau Desktop.
