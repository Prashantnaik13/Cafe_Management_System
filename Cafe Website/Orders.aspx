<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Orders.aspx.cs"
    Inherits="Cafe_Website.Orders"
    MasterPageFile="~/AdminMaster.master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
    .orders-title {
        font-size: 26px;
        font-weight: 700;
        margin-bottom: 20px;
        display: flex;
        align-items: center;
        gap: 10px;
    }

    .orders-table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    .orders-table th {
        background: #f1b800;
        padding: 14px;
        text-align: left;
        font-weight: 700;
        border-bottom: 1px solid #ddd;
    }

    .orders-table td {
        padding: 14px;
        border-bottom: 1px solid #eee;
        vertical-align: middle;
    }

    .status {
        padding: 6px 14px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 600;
        display: inline-block;
    }

    .Unpaid { background: #ffeeba; color: #856404; }
    .Paid { background: #cce5ff; color: #004085; }
    .Cancelled { background: #d4edda; color: #155724; }

    .btn-action {
    border: none;
    padding: 6px 14px;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
    margin-right: 6px;
    color: #fff;
}

/* 🔵 View */
.btn-view {
    background: #0d6efd;
}
.btn-view:hover {
    background: #0b5ed7;
}

/* 🟡 Next Status */
.btn-next {
    background: #f4b400;
    color: #2b1d17;
}
.btn-next:hover {
    background: #d39e00;
}

/* 🔴 Delete */
.btn-delete {
    background: #dc3545;
}
.btn-delete:hover {
    background: #bb2d3b;
}


</style>

<div class="orders-title">
    🛒 Manage Orders
</div>

<asp:GridView 
    ID="OrdersGrid" 
    runat="server"
    AutoGenerateColumns="False"
    CssClass="orders-table"
    GridLines="None"
    OnRowCommand="OrdersGrid_RowCommand">

    <Columns>

        <asp:BoundField DataField="order_id" HeaderText="Order ID" />
        <asp:BoundField DataField="customer_name" HeaderText="Customer" />
        <asp:BoundField DataField="total_amount" HeaderText="Amount (₹)" />
        <asp:BoundField DataField="created_at" HeaderText="Date" />

        <asp:TemplateField HeaderText="Status">
            <ItemTemplate>
                <span class='status <%# Eval("status") %>'>
                    <%# Eval("status") %>
                </span>
            </ItemTemplate>
        </asp:TemplateField>

       <asp:TemplateField HeaderText="Actions">
    <ItemTemplate>

        <asp:Button ID="btnView" runat="server" Text="View"
            CssClass="btn-action btn-view"
            CommandName="ViewOrder"
            CommandArgument='<%# Eval("order_id") %>' />

        <asp:Button ID="btnNext" runat="server" Text="Next Status"
            CssClass="btn-action btn-next"
            CommandName="NextStatus"
            CommandArgument='<%# Eval("order_id") %>' />

        <asp:Button ID="btnDelete" runat="server" Text="Delete"
            CssClass="btn-action btn-delete"
            CommandName="DeleteOrder"
            CommandArgument='<%# Eval("order_id") %>' />

    </ItemTemplate>
</asp:TemplateField>





    </Columns>

</asp:GridView>

</asp:Content>
