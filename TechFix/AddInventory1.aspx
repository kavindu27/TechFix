<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddInventory1.aspx.cs" Inherits="TechFix.AddInventory1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <title>Add Inventory Item</title>
   <style>
/* General Reset */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Body */
body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    color: #333;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

/* Container */
.container {
    width: 90%;
    max-width: 600px;
    background-color: #fff;
    padding: 40px;
    margin: 20px auto;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
    text-align: center;
}

/* Heading */
h1 {
    font-size: 24px;
    margin-bottom: 25px;
    color: #444;
}

/* Input fields */
.input-text {
    width: 100%;
    padding: 12px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 16px;
    transition: border-color 0.3s ease;
}

/* Focus effect */
.input-text:focus {
    border-color: #007bff;
    outline: none;
}

/* Submit Button */
.btn-submit {
    width: 100%;
    padding: 15px;
    background-color: #444;
    color: white;
    font-size: 16px;
    font-weight: bold;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    transition: background-color 0.3s ease;
}

/* Hover effect on button */
.btn-submit:hover {
    background-color: #666;
}

/* Button focus */
.btn-submit:focus {
    outline: none;
    background-color: #555;
}

/* Responsive design */
@media (max-width: 600px) {
    .container {
        padding: 20px;
    }

    h1 {
        font-size: 20px;
    }

    .input-text {
        font-size: 14px;
    }

    .btn-submit {
        font-size: 14px;
        padding: 12px;
    }
}
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container"> <!-- Add 'container' class here -->
            <h1>Add Inventory Item1</h1>
            <label for="txtSupplierID">Supplier ID:</label>
            <asp:TextBox ID="txtSupplierID" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label>Item Name:</label>
            <asp:TextBox ID="txtItemName" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label>Quantity:</label>
            <asp:TextBox ID="txtQuantity" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label>Unit Price:</label>
            <asp:TextBox ID="txtUnitPrice" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <asp:Button ID="btnAddItem" runat="server" Text="Add Item" CssClass="btn-submit" OnClick="btnAddItem_Click" />
        </div>
    </form>
</body>
</html>
