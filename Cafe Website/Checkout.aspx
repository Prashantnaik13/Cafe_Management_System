<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Checkout.aspx.cs"
    Inherits="WebApplication1.Checkout"
    MasterPageFile="~/Master.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
   
.pay-btn{
    background:#f4b400;
    color:#2b1d17;
    font-weight:700;
    border:none;
    padding:12px;
    width:100%;
    border-radius:8px;
    font-size:16px;
    cursor:pointer;
}
.pay-btn:hover{
    background:#e6a700;
}


.checkout-box {
    width: 500px;
    margin: 40px auto;
    padding: 25px;
    background: white;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}
.checkout-box input, textarea {
    width: 100%;
    padding: 10px;
    margin-bottom: 15px;
}
.btn {
    background: #28a745;
    color: white;
    padding: 12px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    width: 100%;
}
</style>

<div class="checkout-box">
    <h2>Checkout</h2>

    <asp:TextBox ID="txtName" runat="server" placeholder="Full Name" />
    <asp:TextBox ID="txtEmail" runat="server" placeholder="Email" />
    <asp:TextBox ID="txtPhone" runat="server" placeholder="Phone" />
    <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="4"
        placeholder="Delivery Address" />

    <asp:Label ID="lblTotal" runat="server" Font-Bold="true"></asp:Label><br /><br />

   <asp:Button ID="btnPayment" runat="server"
    Text="Proceed to Payment"
    CssClass="pay-btn"
    OnClick="btnPayment_Click" />


    <br /><br />
    <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
</div>

</asp:Content>
