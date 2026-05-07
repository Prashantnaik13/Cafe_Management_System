<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Payment.aspx.cs"
    Inherits="Cafe_Website.Payment" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Payment</title>

<script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<style>
body{
    font-family:Arial;
    background:#f4f4f4;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}
.card{
    background:#fff;
    padding:30px;
    width:420px;
    border-radius:12px;
    box-shadow:0 10px 25px rgba(0,0,0,.15);
}
.btn{
    width:100%;
    padding:14px;
    background:#2e7d32;
    color:#fff;
    border:none;
    border-radius:8px;
    font-size:16px;
    font-weight:700;
    cursor:pointer;
}
.amount{
    text-align:center;
    font-size:20px;
    margin:20px 0;
}
</style>
</head>

<body>
<form runat="server">
    <div class="card">
        <h2 style="text-align:center;">💳 Secure Payment</h2>

        <div class="amount">
            Amount: ₹ <asp:Label ID="lblAmount" runat="server" />
        </div>

        <asp:Button ID="btnPay" runat="server"
            Text="Pay with Razorpay"
            CssClass="btn"
            OnClientClick="return payNow();" />
    </div>

    <asp:HiddenField ID="hfAmount" runat="server" />
</form>

<script>
function payNow() {

    var options = {
        "key": "rzp_test_xxxxxxxx", // 🔴 YOUR KEY ID
        "amount": document.getElementById('<%=hfAmount.ClientID%>').value,
        "currency": "INR",
        "name": "Cafe Delight",
        "description": "Order Payment",
        "handler": function (response) {
            window.location =
              "PaymentSuccess.aspx?payment_id=" + response.razorpay_payment_id;
        },
        "theme": { "color": "#f4b400" }
    };

    var rzp = new Razorpay(options);
    rzp.open();
    return false;
}
</script>

</body>
</html>
