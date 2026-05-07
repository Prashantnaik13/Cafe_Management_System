<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RazorpayPayment.aspx.cs"
    Inherits="WebApplication1.RazorpayPayment" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <title>Payment</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .payment-wrapper {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 25px;
        }

        .card {
            background: #fff;
            border-radius: 14px;
            padding: 25px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        }

        h2, h3 {
            margin-top: 0;
            margin-bottom: 20px;
            font-weight: 700;
            color: #222;
        }

        /* LEFT */
        .method-box {
            border: 1px solid #e3e6ea;
            border-radius: 10px;
            padding: 15px;
            margin-bottom: 20px;
        }

        .method-box label {
            display: block;
            font-weight: 600;
            margin-bottom: 10px;
            cursor: pointer;
        }

        .upi-section {
            text-align: center;
            margin-top: 20px;
        }

        .upi-section img {
            width: 220px;
            height: 220px;
            border: 1px dashed #ccc;
            border-radius: 10px;
            padding: 10px;
            background: #fafafa;
        }

        .upi-id {
            margin-top: 10px;
            font-size: 14px;
            color: #555;
        }

        .input {
            width: 100%;
            padding: 10px;
            margin: 6px 0 12px;
            border-radius: 6px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        .btn {
            display: inline-block;
            margin-top: 15px;
            background: #19a34a;
            color: #fff;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
        }

        .btn:hover {
            background: #14833c;
        }

        /* RIGHT – ORDER SUMMARY */
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 15px;
            color: #555;
        }

        .summary-row span:last-child {
            font-weight: 600;
        }

        .summary-row.total {
            font-weight: 700;
            font-size: 18px;
            color: #000;
            border-top: 1px solid #eee;
            padding-top: 12px;
            margin-top: 15px;
        }

        .btn-full {
            width: 100%;
            margin-top: 20px;
            padding: 14px;
            font-size: 16px;
        }

        @media(max-width: 900px) {
            .payment-wrapper {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

<div class="container">
    <h2>Payment</h2>

    <div class="payment-wrapper">

        <!-- LEFT SIDE -->
        <div class="card">
            <h3>Select Payment Method</h3>

            <div class="method-box">
                <label>
                    <asp:RadioButton ID="rbUPI" runat="server"
                        GroupName="pay" Checked="true"
                        AutoPostBack="true"
                        OnCheckedChanged="PaymentModeChanged" />
                    UPI
                </label>

                <label>
                    <asp:RadioButton ID="rbCard" runat="server"
                        GroupName="pay"
                        AutoPostBack="true"
                        OnCheckedChanged="PaymentModeChanged" />
                    Debit / Credit Card
                </label>
            </div>

            <!-- UPI PANEL -->
            <asp:Panel ID="pnlUPI" runat="server">
                <div class="upi-section">
                    <h4>UPI Payment</h4>
                    <p>Scan using GPay, PhonePe, Paytm, etc.</p>
                    <img src="images/upi_qr.png" alt="UPI QR" />
                    <div class="upi-id">
                        UPI ID: <b>7900974796@axl</b>
                    </div>

                    <asp:Button ID="btnUPIPay" runat="server"
                        Text="Pay Using UPI App" CssClass="btn" />
                </div>
            </asp:Panel>

            <!-- CARD PANEL -->
            <asp:Panel ID="pnlCard" runat="server" Visible="false">
                <div class="upi-section" style="text-align:left;">
                    <h4>Card Payment</h4>

                    <label>Card Number</label>
                    <asp:TextBox ID="txtCardNumber" runat="server"
                        CssClass="input" placeholder="1234 5678 9012 3456" />

                    <label>Name on Card</label>
                    <asp:TextBox ID="txtName" runat="server"
                        CssClass="input" placeholder="Card Holder Name" />

                    <div style="display:flex; gap:10px;">
                        <div style="flex:1;">
                            <label>Expiry</label>
                            <asp:TextBox ID="txtExpiry" runat="server"
                                CssClass="input" placeholder="MM/YY" />
                        </div>
                        <div style="flex:1;">
                            <label>CVV</label>
                            <asp:TextBox ID="txtCVV" runat="server"
                                CssClass="input" TextMode="Password" placeholder="***" />
                        </div>
                    </div>

                    <asp:Button ID="btnCardPay" runat="server"
                        Text="Pay Using Card" CssClass="btn"
                        OnClick="btnCardPay_Click" />
                </div>
            </asp:Panel>
        </div>

        <!-- RIGHT SIDE -->
        <div class="card">
            <h3>Order Summary</h3>

            <div class="summary-row">
                <span>Subtotal</span>
                <span>₹ <asp:Label ID="lblSubtotal" runat="server" /></span>
            </div>

            <div class="summary-row">
                <span>Service Charges</span>
                <span>₹ <asp:Label ID="lblService" runat="server" /></span>
            </div>

            <div class="summary-row total">
                <span>Total</span>
                <span>₹ <asp:Label ID="lblTotal" runat="server" /></span>
            </div>

            <asp:Button ID="btnComplete" runat="server"
                Text="Complete Payment"
                CssClass="btn btn-full"
                OnClick="btnComplete_Click" />
        </div>

    </div>
</div>

</form>
</body>
</html>
