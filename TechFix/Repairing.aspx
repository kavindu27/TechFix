<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Repairing.aspx.cs" Inherits="TechFix.Repairing" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
    <title>Repair Request View</title>
    <style>
        body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    padding: 20px;
}

.container {
    background-color: #fff;
    padding: 20px;
    margin: 0 auto;
    max-width: 800px;
    border-radius: 5px;
    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
}

h2 {
    text-align: center;
    margin-bottom: 20px;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 20px;
}

thead {
    background-color: #007bff;
    color: white;
}

th, td {
    border: 1px solid #ccc;
    padding: 10px;
    text-align: left;
}

th {
    font-weight: bold;
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

tr:hover {
    background-color: #e9ecef;
}

    </style>
</head>
<body>
    <div class="container">
        <h2>Repair Requests</h2>
        <table>
            <thead>
                <tr>
                    <th>Request ID</th>
                    <th>Customer Name</th>
                    <th>Repair Type</th>
                    <th>Description</th>
                    <th>Status</th>
                    <th>Request Date</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="RepairRequestRepeater" runat="server">
                    <ItemTemplate>
                        <tr>
                            <td><%# Eval("RequestID") %></td>
                            <td><%# Eval("CustomerName") %></td>
                            <td><%# Eval("RepairType") %></td>
                            <td><%# Eval("Description") %></td>
                            <td><%# Eval("Status") %></td>
                            <td><%# Eval("RequestDate", "{0:yyyy-MM-dd}") %></td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</body>
</html>