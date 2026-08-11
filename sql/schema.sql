CREATE DATABASE IF NOT EXISTS credit_card_db;
USE credit_card_db;

DROP TABLE IF EXISTS bank_churners;

CREATE TABLE bank_churners (
    CLIENTNUM INT PRIMARY KEY,
    Attrition_Flag VARCHAR(50),
    Customer_Age INT,
    Gender VARCHAR(10),
    Dependent_count INT,
    Education_Level VARCHAR(50),
    Marital_Status VARCHAR(50),
    Income_Category VARCHAR(50),
    Card_Category VARCHAR(50),
    Months_on_book INT,
    Total_Relationship_Count INT,
    Months_Inactive_12_mon INT,
    Contacts_Count_12_mon INT,
    Credit_Limit DECIMAL(12, 2),
    Total_Revolving_Bal DECIMAL(12, 2),
    Avg_Open_To_Buy DECIMAL(12, 2),
    Total_Amt_Chng_Q4_Q1 DECIMAL(8, 4),
    Total_Trans_Amt DECIMAL(12, 2),
    Total_Trans_Ct INT,
    Total_Ct_Chng_Q4_Q1 DECIMAL(8, 4),
    Avg_Utilization_Ratio DECIMAL(8, 4),
    Naive_Bayes_Classifier_1 DECIMAL(10, 6),
    Naive_Bayes_Classifier_2 DECIMAL(10, 6)
);