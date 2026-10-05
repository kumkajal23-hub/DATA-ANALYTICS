import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("food_delivery_data.csv", parse_dates=["Order_Date"])

print("Total orders:", len(df))
print("Net revenue:", round(df["Net_Revenue"].sum(), 2))
print("Average order value:", round(df["Order_Value"].mean(), 2))
print("Average delivery time:", round(df["Delivery_Time_Min"].mean(), 2), "minutes")
print("Cancellation rate:", round((df["Order_Status"].eq("Cancelled").mean())*100, 2), "%")

by_restaurant = df.groupby("Restaurant")["Net_Revenue"].sum().sort_values(ascending=False)
by_restaurant.plot(kind="bar", title="Revenue by Restaurant", xlabel="Restaurant", ylabel="Net Revenue")
plt.tight_layout()
plt.show()
