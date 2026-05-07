<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ViewOrder.aspx.cs"
    Inherits="Cafe_Website.ViewOrder" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>View Order</title>

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 30px;
        }

        .card {
            max-width: 900px;
            margin: auto;
            background: #fff;
            padding: 30px 35px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.12);
        }

        h2 {
            margin-top: 0;
            color: #2b1d17;
            border-bottom: 2px solid #f4b400;
            padding-bottom: 10px;
        }

        .order-info {
            margin: 20px 0;
            line-height: 1.8;
            font-size: 15px;
        }

        .order-info b {
            color: #444;
            display: inline-block;
            width: 120px;
        }

        .grid {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
        }

        .grid th {
            background: #f4b400;
            color: #2b1d17;
            padding: 10px;
            text-align: left;
        }

        .grid td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        .grid tr:nth-child(even) {
            background: #fafafa;
        }

        .back-btn {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            background: #2b1d17;
            color: #fff;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 600;
        }

        .back-btn:hover {
            background: #1e140f;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <div class="card">

            <h2>Order Details</h2>

            <div class="order-info">
                <asp:Label ID="lblOrderInfo" runat="server" />
            </div>

            <asp:GridView ID="gvItems" runat="server" CssClass="grid"
                AutoGenerateColumns="false">
                <Columns>
                    <asp:BoundField DataField="item_name" HeaderText="Item" />
                    <asp:BoundField DataField="quantity" HeaderText="Qty" />
                    <asp:BoundField DataField="price" HeaderText="Price" DataFormatString="₹{0:F2}" />
                    <asp:BoundField DataField="total" HeaderText="Total" DataFormatString="₹{0:F2}" />
                </Columns>
            </asp:GridView>

            <a href="Orders.aspx" class="back-btn">⬅ Back to Orders</a>

        </div>
    </form>
</body>
</html>
