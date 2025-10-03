<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SupplierDashboard.aspx.cs" Inherits="TechFix.SupplierDashboard" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Supplier Dashboard</title>
    <style>
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
    background-color: #000000; /* Black background */
}

.header {
    background-color: #000000; /* Black header */
    color: #ffffff;
    padding: 20px;
    text-align: center;
}

.header h1 {
    margin: 0;
}

.header nav ul {
    list-style-type: none;
    padding: 0;
}

.header nav ul li {
    display: inline;
    margin-right: 20px;
}

.header nav ul li a {
    color: #ffffff;
    text-decoration: none;
}

.content {
    padding: 20px;
    text-align: center;
    color: #ffffff;
}

.statistics {
    margin-bottom: 20px;
}

.stats-grid {
    display: flex;
    justify-content: space-between;
    gap: 20px;
}

.stat-item {
    background-color: #333333; /* Dark grey background for stat items */
    padding: 20px;
    border-radius: 5px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.5); /* Darker shadow */
    text-align: center;
    width: 23%;
}

.stat-item h3 {
    margin-bottom: 10px;
    color: #ffffff; /* White for stat headings */
}

.recent-orders table {
    width: 100%;
    border-collapse: collapse;
}

.recent-orders table th, .recent-orders table td {
    padding: 12px;
    text-align: left;
    border-bottom: 1px solid #444444; /* Darker border */
}

.recent-orders table th {
    background-color: #222222; /* Dark grey for table header */
    color: #ffffff; /* White text */
}

.recent-orders table td {
    background-color: #333333; /* Dark grey for table cells */
}

.recent-orders table tr:hover {
    background-color: #555555; /* Slightly lighter grey hover effect */
}

.button {
    background-color: #007bff; /* Bright blue button */
    color: #ffffff;
    padding: 10px 20px;
    text-align: center;
    border-radius: 5px;
    text-decoration: none;
    display: inline-block;
    font-size: 16px;
}

    </style>
</head>
<body>
    <div class="dashboard-container">
        <header class="header">
            <h1>Supplier Dashboard</h1>
            <nav>
                <ul>
                    <li><a href="Home.aspx">Home</a></li>
                    <li><a href="viewOrders.aspx">Orders</a></li>
                    <li><a href="AddInventory.aspx">Inventory</a></li>
                    <li><a href="Repairing.aspx">Repairing</a></li>
                    <li><a href="manageInventory.aspx">Manage Inventory</a></li>
                    <li><a href="viewQuotation.aspx">View Quotation</a></li>
                    <li><a href="addQuotation.aspx">Add Quotation</a></li>
                    <li><a href="ContactUs.aspx">Contact Us</a></li>
                    <li><a href="Login.aspx">Logout</a></li>
                </ul>
            </nav>
        </header>

        <div class="content">
            <section class="statistics">
                <h2>Statistics</h2>
                <div class="stats-grid">
                    <div class="stat-item">
                        <h3>Orders</h3>
                        <a href="viewOrders.aspx">Orders</a>      
                    </div>
                    <div class="stat-item">
                        <h3>Manage Inventory</h3>
                        <a href="manageInventory.aspx">Manage Inventory</a>                       
                    </div>
                    <div class="stat-item">
                        <h3>Inventory</h3>
                        <a href="AddInventory.aspx">Inventory</a>                       
                    </div>
                    <div class="stat-item">
                        <h3>Add Quotation</h3>
                        <a href="addQuotation.aspx">Add Quotation</a>
                    </div>
                </div>
            </section>
        </div>
    </div>
</body>
</html>
