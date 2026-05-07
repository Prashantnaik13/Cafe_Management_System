<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="PaymentSuccess.aspx.cs"
    Inherits="WebApplication1.PaymentSuccess" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Payment Successful</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f5f7fa;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .card {
            background: #fff;
            width: 380px;
            padding: 30px;
            border-radius: 16px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.12);
        }

        .check {
            font-size: 60px;
            color: #28a745;
        }

        h2 {
            color: #28a745;
            margin-bottom: 10px;
        }

        .info {
            text-align: left;
            margin: 20px 0;
            font-size: 15px;
        }

        .info div {
            margin-bottom: 8px;
        }

        .total {
            font-size: 20px;
            font-weight: 700;
            margin: 15px 0;
        }

        .btn {
            width: 100%;
            padding: 12px;
            margin-top: 10px;
            border: none;
            border-radius: 8px;
            color: #fff;
            font-weight: 600;
            cursor: pointer;
            font-size: 15px;
        }

        .yellow { background: #fbbc04; color: #000; }
        .green { background: #28a745; }
        .dark { background: #555; }
    </style>
</head>
<body>
    <form runat="server">
        <div class="card">
            <div class="check">✔</div>
            <h2>Payment Successful</h2>
            <p>Your order has been placed successfully.</p>

            <div class="info">
                <div><b>Order ID:</b> <asp:Label ID="lblOrderId" runat="server" /></div>
                <div><b>Payment ID:</b> <asp:Label ID="lblPaymentId" runat="server" /></div>
            </div>

            <div class="total">
                Total Paid: ₹ <asp:Label ID="lblTotal" runat="server" />
            </div>

            <asp:Button ID="btnReceipt" runat="server" Text="Download Receipt"
                CssClass="btn yellow" OnClick="btnReceipt_Click" />

            <asp:Button ID="btnView" runat="server" Text="View Order Details"
                CssClass="btn green" OnClick="btnView_Click" />

            <asp:Button ID="btnShop" runat="server" Text="Continue Shopping"
                CssClass="btn dark" OnClick="btnShop_Click" />
        </div>
    </form>
</body>
</html>
