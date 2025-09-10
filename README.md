  # 🛫 Airline Flights Data Analysis (SQL Project)
 # 📌 Project Overview

This project analyzes airline flight data using SQL Server (MSSQL).
The dataset contains ~300k rows of flight information including airline, routes, class, duration, stops, price, and booking window.

The goal of this project is to derive business insights about:

Flight pricing trends

Popular airlines and routes

Impact of class, stops, and booking window on ticket prices

Revenue optimization strategies for airlines

# 📂 Dataset

File: airlines_flights_data.csv

Rows: 300,153

Columns:

✈️ airline – Airline name

🔢 flight – Flight code

🌆 source_city – Departure city

🏙️ destination_city – Arrival city

⏰ departure_time, arrival_time – Flight timings

🛑 stops – Number of stops

🪑 class – Business / Economy

⏳ duration – Flight duration (hours)

📅 days_left – Days left for departure

💵 price – Ticket price

# 🔍 Analysis Performed
# ✈️ Airline Analysis

Average ticket price by airline

Airline with maximum flights

Airlines operating both Economy & Business

# 🌍 Route Analysis

Most popular routes (highest number of flights)

Most expensive routes on average

# 💺 Class & Pricing

Price difference between Economy vs Business class

Airline-wise comparison of Business/Economy pricing

# ⏳ Stops & Duration

Effect of non-stop vs 1-stop flights on pricing

Average flight duration by airline

# 📅 Booking Window Analysis

Cheapest booking window (0–3 days, 4–7 days, 8–14 days, 15–30 days, 30+ days)

# 📊 Key Insights

🥇 Vistara has the highest average ticket price.

🛫 IndiGo operates the largest number of flights (market leader).

💺 Business class tickets are on average 3x more expensive than Economy.

🚫 Non-stop flights cost significantly more than 1-stop flights.

📅 Tickets booked 15–30 days before departure are the cheapest.

🌍 Routes like Delhi → Mumbai and Bangalore → Delhi are the busiest.

# 🛠 Tools & Technologies

🗄 SQL Server (MSSQL) – Data analysis & querying

🖥 MySQL Workbench – Dataset loading & exploration

📊 Excel / Power BI (optional) – For visualization

# 📌 How to Run the Project

Clone this repository

git clone https://github.com/Pritish1607Tiwari/Airlines_Flight_Analysis.git


Import the dataset (airlines_flights_data.csv) into SQL Server / MySQL Workbench.

Run the SQL scripts provided in analysis_queries.sql.

Check results in your SQL environment.

# 📑 Files in Repository

📂 airlines_flights_data.csv → Dataset

📜 analysis_queries.sql → All SQL queries used in analysis

📘 Airline_SQL_Case_Study.pdf → Final report with insights

📝 README.md → Project documentation (this file)

# 🚀 Future Work

📊 Create interactive Power BI Dashboard.

📈 Perform time-series forecasting of ticket prices.

🤖 Apply machine learning models to predict flight prices.

# ✍️ Author

👤 Pritish Tiwari
📧 pritish1607tiwari@gmail.com

🔗 linkedin.com/in/pritishtiwari
