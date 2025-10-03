<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="manageInventory1.aspx.cs" Inherits="TechFix.manageInventory1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Manage Inventory</title>
    <link rel="stylesheet" href="ViewStyle.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>Manage Inventory</h1>
            
            <!-- Add Inventory Item -->
            <label for="txtItemName">Item Name:</label>
            <asp:TextBox ID="txtItemName" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label for="txtQuantity">Quantity:</label>
            <asp:TextBox ID="txtQuantity" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <label for="txtPrice">Price:</label>
            <asp:TextBox ID="txtPrice" runat="server" CssClass="input-text"></asp:TextBox><br /><br />

            <asp:Button ID="btnAddItem" runat="server" Text="Add Item" OnClick="btnAddItem_Click" CssClass="btn-submit" />
            <asp:Button ID="btnUpdateItem" runat="server" Text="Update Item" OnClick="btnUpdateItem_Click" CssClass="btn-submit" />
            <asp:Button ID="btnDeleteItem" runat="server" Text="Delete Item" OnClick="btnDeleteItem_Click" CssClass="btn-submit" />
        </div>
    </form>
</body>
</html>
