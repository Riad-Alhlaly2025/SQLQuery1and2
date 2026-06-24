SELECT
I.InvoiceID,
C.CustomerName,
C.Phone,
I.InvoiceDate,
P.ProductName,
I.Quantity,
P.Price,
I.TotalAmount AS Total
FROM Invoices I
INNER JOIN Customers C ON I.CustomerID = C.CustomerID
INNER JOIN Products P ON I.ProductID = P.ProductID