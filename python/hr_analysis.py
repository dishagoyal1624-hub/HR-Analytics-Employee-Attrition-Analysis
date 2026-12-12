import pandas as pd
import os

BASE_DIR = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
csv_path = os.path.join(BASE_DIR, "data", "HR_Analytics.csv")

df = pd.read_csv(csv_path)
print(df.head())
print(df.shape)

# Check missing values in each column
missing_values = df.isnull().sum()

# Display only columns with missing values
print("Columns with missing values : ")
print(missing_values[missing_values > 0])

# Total missing values in the dataset
print("\nTotal missing values : ", df.isnull().sum().sum())

# Check Duplicate records
duplicates = df.duplicated().sum()
print("Total duplicates : ", duplicates)

# Check datatypes of all columns
print("Data Types pf each column : ")
print(df.dtypes)

# Check Unique Values
print("Attrition Values : ")
print(df["Attrition"].unique())

print("\nDepartment Values : ")
print(df["Department"].unique())

print("\nOverTime Values : ")
print(df["OverTime"].unique())

print("\nBusinessTravel Values : ")
print(df["BusinessTravel"].unique())

# Summary statistics of numerical columns
print(df.describe())

# Q How many employees left the company, and what percentage of employees left?
# Attrition Count
attrition_count = df["Attrition"].value_counts()
print("Attrition Count : ",attrition_count)

# Calculate Attrition Percentage
total_employees = len(df)
employees_left = (df["Attrition"] == "Yes").sum()
attrition_percentage = (employees_left / total_employees) * 100
print("\nTtotal Employees : ",total_employees)
print("Employees Left : ",employees_left)
print("Attrition Percentage : ",round(attrition_percentage , 2), "%")

# Q Which department has the highest attrition rate?
department_attrition = df.groupby("Department").agg(
   total_employees = ("EmployeeNumber","count"),
   employees_left = ("Attrition",lambda x :(x == "Yes").sum())
)
department_attrition["attrition %"] = (
       department_attrition["employees_left"] / department_attrition["total_employees"]
) * 100 
department_attrition["attrition %"] = (
      department_attrition["attrition %"].apply( lambda x : f"{x:.2f}%")
)
print(department_attrition)

# Q Overtime VS Attrition
overtime_attrition = df.groupby("OverTime").agg(
   total_employees = ("EmployeeNumber","count"),
   employees_left = ("Attrition",lambda x :(x == "Yes").sum())
)
overtime_attrition["attrition %"] = (
    overtime_attrition["employees_left"] / overtime_attrition["total_employees"]
) * 100
overtime_attrition["attrition %"] = (
      overtime_attrition["attrition %"].apply( lambda x : f"{x:.2f}%")
)
print(overtime_attrition)

# Q Monthly Income vs Attrition
monthly_income_attrition = df.groupby("Attrition").agg(
   total_employees = ("EmployeeNumber","count"),
   monthly_income = ("MonthlyIncome","mean")
)
monthly_income_attrition["monthly_income"] = (
      monthly_income_attrition["monthly_income"]
)
print(monthly_income_attrition)

# Q Job Satisfaction vs Attrition
job_satisfaction_attrition = df.groupby("JobSatisfaction").agg(
   total_employees = ("EmployeeNumber","count"),
   employees_left = ("Attrition",lambda x :(x == "Yes").sum())
)
job_satisfaction_attrition["attrition %"] = (
    job_satisfaction_attrition["employees_left"] / job_satisfaction_attrition["total_employees"]
) * 100
job_satisfaction_attrition["attrition %"] = (
      job_satisfaction_attrition["attrition %"].apply( lambda x : f"{x:.2f}%")
)
print(job_satisfaction_attrition)

# Q Years at Company vs Attrition
df["Experience_Group"] = pd.cut(
    df["YearsAtCompany"],
    bins=[-1, 2, 5, 10, float("inf")],
    labels=["0-2 Years", "3-5 Years", "6-10 Years", "More than 10 Years"]
)

years_attrition = df.groupby("Experience_Group", observed=True).agg(
    total_employees=("EmployeeNumber", "count"),
    employees_left=("Attrition", lambda x: (x == "Yes").sum())
)

years_attrition["attrition_percentage"] = (
    years_attrition["employees_left"] / years_attrition["total_employees"] * 100
).apply( lambda x : f"{x:.2f}%")

print(years_attrition)

# Q. Age Group vs Attrition
df["Age_Group"] = pd.cut(
    df["Age"],
    bins = [17,25,35,45,55,60],
    labels = ["18-25","26-35","36-45","46-55","56-60"]
)
age_attrition = df.groupby("Age_Group",observed=True).agg(
    total_employees = ("EmployeeNumber","count"),
    employees_left = ("Attrition",lambda x : (x == "Yes").sum())
)
age_attrition["attrition_percentage"] = (
    age_attrition["employees_left"] / age_attrition["total_employees"] * 100 
).apply(lambda x : f"{x : .2f}%")
print(age_attrition)

# Q.Job Role vs Attrition
role_attrition = df.groupby("JobRole").agg(
    total_employees = ("EmployeeNumber","count"),
    employees_left = ("Attrition",lambda x : (x == "Yes").sum())
)
role_attrition["attrition_percentage"] = (
    role_attrition["employees_left"] / role_attrition["total_employees"] * 100
).apply(lambda x : f"{x : .2f}%")
print(role_attrition)

# Q.Work-Life Balance vs Attrition
worklife_attrition = df.groupby("WorkLifeBalance").agg(
    total_employees = ("EmployeeNumber","count"),
    employees_left = ("Attrition",lambda x : (x == "Yes").sum())
)
worklife_attrition["attrition_percentage"] = (
    worklife_attrition["employees_left"] / worklife_attrition["total_employees"] * 100
).apply(lambda x : f"{x : .2f}%")
print(worklife_attrition)

# Q.Education Field vs Attrition
educationfield_attrition = df.groupby("EducationField").agg(
    total_employees = ("EmployeeNumber","count"),
    employees_left = ("Attrition",lambda x : (x == "Yes").sum())
)
educationfield_attrition["attrition_percentage"] = (
    educationfield_attrition["employees_left"] / educationfield_attrition["total_employees"] * 100
).apply(lambda x : f"{x : .2f}%")
print(educationfield_attrition)
