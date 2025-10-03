<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ViewMessages.aspx.cs" Inherits="TechFix.ViewMessages" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>View Messages - TechFix</title>
    <style>
        body {
    font-family: Arial, sans-serif;
    margin: 20px;
    padding: 0;
    background-color: #f7f7f7;
}

h1 {
    color: #333;
}

.message-table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

.message-table th, .message-table td {
    border: 1px solid #ddd;
    padding: 8px;
    text-align: left;
}

.message-table th {
    background-color: #4CAF50;
    color: white;
}

.message-table tr:nth-child(even) {
    background-color: #f2f2f2;
}

.message-table tr:hover {
    background-color: #ddd;
}

form {
    width: 80%;
    margin: 0 auto;
}

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>Customer Messages</h1>
        <asp:Label ID="lblStatus" runat="server" ForeColor="Red"></asp:Label>
    <asp:GridView ID="MessagesGrid" runat="server" AutoGenerateColumns="False" CssClass="message-table">
    <Columns>
        <asp:BoundField DataField="Name" HeaderText="Name" />
        <asp:BoundField DataField="Email" HeaderText="Email" />
        <asp:BoundField DataField="Message" HeaderText="Message" />
        <asp:BoundField DataField="CreatedAt" HeaderText="Date Submitted" DataFormatString="{0:yyyy-MM-dd}" />
    </Columns>
</asp:GridView>
    </form>
</body>
</html>
