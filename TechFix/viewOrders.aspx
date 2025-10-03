<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewOrders.aspx.cs" Inherits="TechFix.viewOrders" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
   <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>View Orders</title>
    <link rel="stylesheet" href="ViewStyle.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>View Orders</h1>
            <asp:GridView ID="gridViewOrders" runat="server" CssClass="grid-table"></asp:GridView>
        </div>
    </form>
</body>
</html>