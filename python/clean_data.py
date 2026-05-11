import pandas as pd
import sqlite3

df = pd.read_csv("../data/online_retail.csv")

df["InvoiceDate"] = pd.to_datetime(df["InvoiceDate"])
df["CustomerID"] = df["CustomerID"].astype('Int64')

df = df.rename(columns={
    "InvoiceNo" : "invoice_no",
    "StockCode" : "stock_code",
    "Description" : "description",
    "Quantity" : "quantity",
    "InvoiceDate" : "invoice_date",
    "UnitPrice" : "unit_price",
    "CustomerID" : "customer_id",
    "Country" : "country"
})

df["description"] = df["description"].str.strip()
df["country"] = df["country"].str.strip()
df["stock_code"] = df["stock_code"].str.strip().str.upper()
df["invoice_no"] = df["invoice_no"].str.strip().str.upper()
df["country"] = df["country"].replace("Unspecified", pd.NA)

conexao = sqlite3.connect("../data/ecommerce.db")

df.to_sql(
    name="sales",
    con=conexao,
    if_exists="replace",
    index=False
)

conexao.close()
