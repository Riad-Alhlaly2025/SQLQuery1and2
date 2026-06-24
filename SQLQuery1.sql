-- 1. إنشاء قاعدة البيانات
CREATE DATABASE SalesDB;
GO

-- التحويل للعمل داخل قاعدة البيانات الجديدة
USE SalesDB;
GO

-- 2. إنشاء جدول المنتجات
CREATE TABLE Products (
    ProductID INT PRIMARY KEY IDENTITY(1,1), -- ترقيم تلقائي
    ProductName NVARCHAR(100) NOT NULL,
    Price DECIMAL(18, 2) NOT NULL,
    StockQuantity INT NOT NULL
);
GO

-- 3. إنشاء جدول العملاء
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1), -- ترقيم تلقائي
    CustomerName NVARCHAR(100) NOT NULL,
    Phone NVARCHAR(20),
    Email NVARCHAR(100)
);
GO

-- 4. إنشاء جدول الفواتير
CREATE TABLE Invoices (
    InvoiceID INT PRIMARY KEY IDENTITY(1,1), -- ترقيم تلقائي
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID), -- ربط بالعميل
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),   -- ربط بالمنتج
    Quantity INT NOT NULL,
    InvoiceDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(18, 2)
);
GO