<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="viewQuotation.aspx.cs" Inherits="TechFix.viewQuotation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
  <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>View Quotations</title>
    <link rel="stylesheet" href="ViewStyle.css" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>View Quotations</h1>
            <asp:GridView ID="gridViewQuotations" runat="server" CssClass="grid-table"></asp:GridView>
        </div>
    </form>
</body>
</html>