<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="placeOrder.aspx.cs" Inherits="TechFix.placeOrder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Place Order</title>
    <style>
        /* General Styles */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    color: #333;
}

/* Container */
.container {
    width: 90%;
    max-width: 600px;
    margin: 50px auto;
    background-color: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

h1 {
    text-align: center;
    margin-bottom: 30px;
    color: #444;
}

/* Input fields */
.input-text {
    width: 100%;
    padding: 10px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 16px;
}

/* Submit Button */
.btn-submit {
    width: 100%;
    padding: 12px;
    background-color: #444;
    color: white;
    font-size: 16px;
    font-weight: bold;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

.btn-submit:hover {
    background-color: #666;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>Place Order</h1>
            <label for="txtOrderID">Order ID:</label>
            <asp:TextBox ID="txtOrderID" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label for="txtSupplierID">Supplier ID:</label>
            <asp:TextBox ID="txtSupplierID" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label for="txtOrderDate">Order Date:</label>
            <asp:TextBox ID="txtOrderDate" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label for="txtTotalAmount">Total Amount:</label>
            <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label for="txtStatus">Status:</label>
            <asp:TextBox ID="txtStatus" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <asp:Button ID="btnPlaceOrder" runat="server" Text="Place Order" OnClick="btnPlaceOrder_Click" CssClass="btn-submit" />
        </div>
    </form>
</body>
</html>
