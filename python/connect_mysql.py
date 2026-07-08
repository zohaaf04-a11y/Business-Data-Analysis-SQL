import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="password",
    database="business_data_analysis"
)

print("✅ Connected to MySQL Successfully!")

connection.close()