import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv("fintech_loan_data.csv")
df["Loan_Amount"] = pd.to_numeric(df["Loan_Amount"], errors="coerce")
df["Outstanding_Amount"] = pd.to_numeric(df["Outstanding_Amount"], errors="coerce")

print("Total loans:", len(df))
print("Total loan amount:", round(df["Loan_Amount"].sum(), 2))
print("Average loan amount:", round(df["Loan_Amount"].mean(), 2))
print("Overdue rate:", round((df["Loan_Status"].eq("Overdue").mean())*100, 2), "%")

by_type = df.groupby("Loan_Type")["Loan_Amount"].sum().sort_values(ascending=False)
by_type.plot(kind="bar", title="Loan Amount by Loan Type", xlabel="Loan Type", ylabel="Loan Amount")
plt.tight_layout()
plt.show()
