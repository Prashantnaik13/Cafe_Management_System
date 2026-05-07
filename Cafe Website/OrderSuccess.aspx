<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="OrderSuccess.aspx.cs"
    Inherits="Cafe_Website.OrderSuccess" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Order Successful</title>
    <style>
        body {
            font-family: Segoe UI;
            background: #f4f4f4;
            display: flex;
            justify-content: center;
            padding: 40px;
        }
        .card {
            background: #fff;
            padding: 30px;
            width: 700px;
            border-radius: 12px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }
        h2 { color: #2e7d32; }

        .items-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .items-table th {
            background: #f4b400;
            color: #2b1d17;
            padding: 10px;
            text-align: left;
        }
        .items-table td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        .right { text-align: right; }

        .btn {
            margin-top: 20px;
            padding: 10px 18px;
            background: #f4b400;
            border: none;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-secondary {
            background: #eeeeee;
            border: 1px solid #ccc;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            margin-left: 10px;
        }
    </style>
</head>
<body>
<form runat="server">
    <div class="card">

        <h2>✅ Order Successful</h2>

        <p><b>Order ID:</b> <asp:Label ID="lblOrderId" runat="server" /></p>
        <p><b>Customer:</b> <asp:Label ID="lblCustomer" runat="server" /></p>
        <p><b>Delivery Address:</b><br />
            <asp:Label ID="lblAddress" runat="server" />
        </p>
        <p><b>Date:</b> <asp:Label ID="lblDate" runat="server" /></p>
        <p><b>Status:</b> <asp:Label ID="lblStatus" runat="server" /></p>

        <!-- ✅ ITEMS TABLE -->
        <asp:GridView ID="gvItems" runat="server"
            AutoGenerateColumns="False"
            CssClass="items-table"
            GridLines="None"
            ShowHeader="true">
            <Columns>
                <asp:BoundField DataField="product_name" HeaderText="Item" />
                <asp:BoundField DataField="quantity" HeaderText="Qty" />
                <asp:BoundField DataField="price" HeaderText="Price (₹)" DataFormatString="{0:F2}" />
                <asp:TemplateField HeaderText="Total (₹)">
                    <ItemTemplate>
                        <%# Convert.ToInt32(Eval("quantity")) * Convert.ToDecimal(Eval("price")) %>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>

        <h3 class="right">Total Amount: ₹ <asp:Label ID="lblTotal" runat="server" /></h3>

        <asp:Button ID="btnPdf" runat="server"
            Text="Download PDF Receipt"
            CssClass="btn"
            OnClick="btnPdf_Click" />

        <asp:Button ID="btnContinue" runat="server"
            Text="Continue Shopping"
            CssClass="btn-secondary"
            OnClick="btnContinue_Click" />
        <asp:Button ID="btnFeedback" runat="server"
    Text="Give Feedback"
    CssClass="btn"
    OnClick="btnFeedback_Click" />


    </div>
</form>
</body>
</html>
