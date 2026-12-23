import pandas as pd

file_path = "Retail_Sales_Analytics_Project.xlsx"
df = pd.read_excel(file_path, sheet_name="Orders")

# BUSINESS KPI ANALYSIS

total_sales = df["Sales"].sum()
total_profit = df["Profit"].sum()
total_cost = df["Cost"].sum()
total_orders = df["OrderID"].nunique()

average_order_value = total_sales / total_orders
profit_margin = (total_profit / total_sales) * 100

print("\n===== RETAIL SALES BUSINESS ANALYSIS =====")

print(f"Total Sales: ₹{total_sales:,.2f}")
print(f"Total Profit: ₹{total_profit:,.2f}")
print(f"Total Cost: ₹{total_cost:,.2f}")
print(f"Total Orders: {total_orders:,}")
print(f"Average Order Value: ₹{average_order_value:,.2f}")
print(f"Profit Margin: {profit_margin:.2f}%")
# MONTHLY SALES ANALYSIS

df["Month"] = df["OrderDate"].dt.month_name()

monthly_sales = df.groupby("Month")["Sales"].sum()

print("\n===== MONTHLY SALES ANALYSIS =====")
print(monthly_sales)

print("\nHighest Sales Month:")
print(monthly_sales.idxmax())

print("\nLowest Sales Month:")
print(monthly_sales.idxmin())
# REGION-WISE SALES ANALYSIS

region_sales = df.groupby("Region")["Sales"].sum().sort_values(ascending=False)

print("\n===== REGION-WISE SALES ANALYSIS =====")
print(region_sales)

print("\nHighest Sales Region:")
print(region_sales.idxmax())

print("\nLowest Sales Region:")
print(region_sales.idxmin())
# REGION-WISE SALES BAR CHART

import matplotlib.pyplot as plt

plt.figure(figsize=(9, 5))

region_sales.plot(kind="bar")

plt.title("Region-wise Sales Analysis")
plt.xlabel("Region")
plt.ylabel("Total Sales (₹)")
plt.xticks(rotation=0)

plt.tight_layout()

plt.savefig("region_sales_chart.png")

plt.close()
# MONTHLY SALES LINE CHART

month_order = [
    "January", "February", "March", "April",
    "May", "June", "July", "August",
    "September", "October", "November", "December"
]

monthly_sales_ordered = monthly_sales.reindex(month_order)

plt.figure(figsize=(11, 5))

monthly_sales_ordered.plot(kind="line", marker="o")

plt.title("Monthly Sales Trend - 2025")
plt.xlabel("Month")
plt.ylabel("Total Sales (₹)")
plt.xticks(rotation=45)
plt.grid(True)

plt.tight_layout()
plt.savefig("monthly_sales_chart.png")
plt.close()
# PRODUCT-WISE SALES ANALYSIS

product_sales = df.groupby("ProductName")["Sales"].sum().sort_values(ascending=False)

print("\n===== PRODUCT-WISE SALES ANALYSIS =====")
print(product_sales)

print("\nHighest Selling Product:")
print(product_sales.idxmax())

print("\nLowest Selling Product:")
print(product_sales.idxmin())
# PRODUCT-WISE SALES BAR CHART

plt.figure(figsize=(11, 6))

product_sales.plot(kind="bar")

plt.title("Product-wise Sales Analysis")
plt.xlabel("Product Name")
plt.ylabel("Total Sales (₹)")
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("product_sales_chart.png")
plt.close()
# CATEGORY-WISE SALES ANALYSIS

category_sales = df.groupby("Category")["Sales"].sum().sort_values(ascending=False)

print("\n===== CATEGORY-WISE SALES ANALYSIS =====")
print(category_sales)

print("\nHighest Selling Category:")
print(category_sales.idxmax())

print("\nLowest Selling Category:")
print(category_sales.idxmin())
# CATEGORY-WISE SALES BAR CHART

plt.figure(figsize=(9, 5))

category_sales.plot(kind="bar")

plt.title("Category-wise Sales Analysis")
plt.xlabel("Category")
plt.ylabel("Total Sales (₹)")
plt.xticks(rotation=0)
plt.tight_layout()

plt.savefig("category_sales_chart.png")
plt.close()
# SALES CHANNEL ANALYSIS

channel_sales = df.groupby("SalesChannel")["Sales"].sum().sort_values(ascending=False)

print("\n===== SALES CHANNEL ANALYSIS =====")
print(channel_sales)

print("\nBest Performing Sales Channel:")
print(channel_sales.idxmax())
# TOP 10 CUSTOMERS ANALYSIS

customer_sales = df.groupby("CustomerID")["Sales"].sum().sort_values(ascending=False)

top_10_customers = customer_sales.head(10)

print("\n===== TOP 10 CUSTOMERS =====")
print(top_10_customers)
# TOP 10 CUSTOMERS BAR CHART

plt.figure(figsize=(11, 6))

top_10_customers.plot(kind="bar")

plt.title("Top 10 Customers by Sales")
plt.xlabel("Customer ID")
plt.ylabel("Total Sales (₹)")
plt.xticks(rotation=45)
plt.tight_layout()

plt.savefig("top_10_customers_chart.png")
plt.close()
# MONTHLY PROFIT ANALYSIS

monthly_profit = df.groupby("Month")["Profit"].sum()

monthly_profit = monthly_profit.reindex(month_order)

print("\n===== MONTHLY PROFIT ANALYSIS =====")
print(monthly_profit)

print("\nHighest Profit Month:")
print(monthly_profit.idxmax())

print("\nLowest Profit Month:")
print(monthly_profit.idxmin())
# MONTHLY PROFIT LINE CHART

plt.figure(figsize=(11, 5))

monthly_profit.plot(kind="line", marker="o")

plt.title("Monthly Profit Trend - 2025")
plt.xlabel("Month")
plt.ylabel("Total Profit (₹)")
plt.xticks(rotation=45)
plt.grid(True)
plt.tight_layout()

plt.savefig("monthly_profit_chart.png")
plt.close()
# EXPORT ANALYSIS RESULTS

with pd.ExcelWriter("Retail_Sales_Analysis_Report.xlsx") as writer:

    monthly_sales_ordered.to_frame("Total Sales").to_excel(
        writer, sheet_name="Monthly Sales"
    )

    region_sales.to_frame("Total Sales").to_excel(
        writer, sheet_name="Region Sales"
    )

    product_sales.to_frame("Total Sales").to_excel(
        writer, sheet_name="Product Sales"
    )

    category_sales.to_frame("Total Sales").to_excel(
        writer, sheet_name="Category Sales"
    )

    channel_sales.to_frame("Total Sales").to_excel(
        writer, sheet_name="Channel Sales"
    )

    top_10_customers.to_frame("Total Sales").to_excel(
        writer, sheet_name="Top Customers"
    )

    monthly_profit.to_frame("Total Profit").to_excel(
        writer, sheet_name="Monthly Profit"
    )

print("\nExcel Analysis Report Exported Successfully!")
# EXPORT CLEANED DATA TO CSV

df.to_csv("Retail_Sales_Cleaned_Data.csv", index=False)

print("\nCleaned Dataset Exported Successfully!")
# DATA QUALITY CHECK

print("\n===== DATA QUALITY CHECK =====")

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Records:")
print(df.duplicated().sum())

print("\nDataset Information:")
print(df.info())