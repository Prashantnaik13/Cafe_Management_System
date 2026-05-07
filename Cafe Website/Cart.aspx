<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Cart.aspx.cs"
    Inherits="Cafe_Website.Cart"
    MasterPageFile="~/Master.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .cart-container {
        width: 90%;
        margin: 40px auto;
        padding: 25px;
        background: #fff;
        border-radius: 10px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }
    table {
        width: 100%;
        margin-top: 20px;
        border-collapse: collapse;
    }
    table th, table td {
        padding: 12px;
        border-bottom: 1px solid #ddd;
        text-align: center;
    }
    .cart-img {
        height: 70px;
        width: 70px;
        border-radius: 6px;
        object-fit: cover;
    }
    .btn {
        padding: 8px 12px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        color: white;
    }
    .btn-update { background: #2b1d17; }
    .btn-remove { background: #c23b2b; }
    .btn-checkout { background: #28a745; margin-top: 20px; float: right; }
    .total-box {
        font-size: 22px;
        font-weight: bold;
        margin-top: 20px;
        text-align: right;
    }
</style>

<div class="cart-container">
    <h2>Your Cart 🛒</h2>

    <asp:GridView ID="CartGrid" runat="server"
        AutoGenerateColumns="False"
        OnRowCommand="CartGrid_RowCommand">

        <Columns>

            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <img src='<%# Eval("ImageUrl") %>' class="cart-img" />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="Name" HeaderText="Item" />

            <asp:BoundField DataField="Price" HeaderText="Price" DataFormatString="₹{0:F2}" />

            <asp:TemplateField HeaderText="Quantity">
                <ItemTemplate>
                    <asp:TextBox ID="txtQty" runat="server"
                        Text='<%# Eval("Quantity") %>' Width="60px" />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Total">
                <ItemTemplate>
                    ₹<%# Eval("Total") %>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>

                    <asp:Button runat="server" Text="Update"
                        CssClass="btn btn-update"
                        CommandName="UpdateItem"
                        CommandArgument='<%# Container.DataItemIndex %>' />

                    <asp:Button runat="server" Text="Remove"
                        CssClass="btn btn-remove"
                        CommandName="RemoveItem"
                        CommandArgument='<%# Container.DataItemIndex %>' />

                </ItemTemplate>
            </asp:TemplateField>

        </Columns>
    </asp:GridView>

    <div class="total-box">
        Total: ₹<asp:Label ID="lblTotal" runat="server" Text="0.00"></asp:Label>
    </div>

    <asp:Button ID="btnCheckout" runat="server"
        Text="Proceed to Checkout"
        CssClass="btn btn-checkout"
        OnClick="btnCheckout_Click" />

</div>

</asp:Content>
