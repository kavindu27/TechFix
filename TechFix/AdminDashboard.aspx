<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="TechFix.AdminDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Admin Dashboard - TechFix</title>
    <link rel="stylesheet" href="AdminStyle.css"/>
</head>
<body>
    <header>
        <div class="container">
            <h1>Admin Dashboard</h1>
            <a class="logout-btn" href="AdminLogin.aspx">Logout</a>
        </div>
    </header>

    <section class="dashboard">
        <div class="container">
            <div class="dashboard-menu">
                <ul>
                    <li><a href="viewQuotation.aspx">View Quotations</a></li>
                    <li><a href="viewInventory.aspx">View Inventory Supplier One</a></li>
                    <li><a href="VIEWinventory1.aspx">View Inventory Supplier Two</a></li>
                    <li><a href="manageInventory.aspx">Supplier One Inventory</a></li>
                    <li><a href="manageInventory1.aspx">Supplier Two Inventory</a></li>
                    <li><a href="placeOrder.aspx">Place Order</a></li>
                    <li><a href="viewOrders.aspx">View Orders</a></li>
                    <li><a href="addProduct.aspx">Add Product</a></li>
                    <li><a href="viewCategory.aspx">View Category</a></li>
                    <li><a href="ViewMessages.aspx">View Messages</a></li>
                    <li><a href="manaeproduct.aspx">Manage Product</a></li>
                    <li><a href="RepairRequestForm.aspx">Repair Request</a></li>
                    <li><a href="Repairing.aspx">Repairing</a></li>
                </ul>
            </div>
       
        </div>
    </section>
</body>
</html>
