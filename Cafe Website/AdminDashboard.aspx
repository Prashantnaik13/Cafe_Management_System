<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs"
    Inherits="Cafe_Website.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
    /* ===== ORANGE SUMMARY CARD STYLE (same as Reports) ===== */
/* SUMMARY CARDS – same as Reports */
/* Same style as Reports cards */
/* Force dashboard cards to look like Reports */
.dashboard-summary {
    display: grid !important;
    grid-template-columns: repeat(4, 1fr) !important;
    gap: 20px !important;
    margin: 25px 0 35px !important;
}

.dashboard-summary .card {
    background: linear-gradient(135deg, #ffb703, #f77f00) !important;
    color: #2b1d17 !important;
    padding: 25px !important;
    border-radius: 14px !important;
    box-shadow: 0 6px 18px rgba(0,0,0,0.15) !important;
    width: auto !important;      /* overrides old fixed widths */
    min-height: 110px;
}

/* Responsive like Reports */
@media(max-width:1000px){
    .dashboard-summary {
        grid-template-columns: repeat(2, 1fr) !important;
    }
}
@media(max-width:600px){
    .dashboard-summary {
        grid-template-columns: 1fr !important;
    }
}



    .recent-orders {
        width: 100%;
        border-collapse: collapse;
        background: #fff;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        margin-top: 15px;
    }

    .recent-orders th {
        background: #f1b800;
        padding: 14px;
        text-align: left;
        font-weight: 700;
    }

    .recent-orders td {
        padding: 14px;
        border-bottom: 1px solid #eee;
    }

    .badge {
        padding: 6px 14px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 600;
        display: inline-block;
    }

    .Unpaid { background: #ffeeba; color: #856404; }
 .Paid { background: #cce5ff; color: #004085; }
 .Cancelled { background: #d4edda; color: #155724; }

</style>

<h2 style="font-weight:700; margin-bottom:25px;">📊 Dashboard Overview</h2>

<!-- ===== SUMMARY CARDS ===== -->
<div class="summary dashboard-summary">
    <div class="card">
        <h4>Total Users</h4>
        <h2><asp:Label ID="lblUsers" runat="server" /></h2>
    </div>

    <div class="card">
        <h4>Total Orders</h4>
        <h2><asp:Label ID="lblOrders" runat="server" /></h2>
    </div>

    <div class="card">
        <h4>Total Revenue</h4>
        <h2>₹ <asp:Label ID="lblRevenue" runat="server" /></h2>
    </div>

    <div class="card">
        <h4>Menu Items</h4>
        <h2><asp:Label ID="lblMenu" runat="server" /></h2>
    </div>
</div>




<!-- ===== RECENT ORDERS ===== -->
<h3>📌 Recent Orders</h3>

<table class="recent-orders">
    <thead>
        <tr>
            <th>Order ID</th>
            <th>Customer</th>
            <th>Total (₹)</th>
            <th>Status</th>
        </tr>
    </thead>

    <tbody>
        <asp:Repeater ID="RecentOrdersRepeater" runat="server">
            <ItemTemplate>
                <tr>
                    <td>#<%# Eval("order_id") %></td>
                    <td><%# Eval("customer_name") %></td>
                    <td>₹ <%# Eval("total_amount") %></td>
                    <td>
                        <span class="badge <%# Eval("status") %>">
                            <%# Eval("status") %>
                        </span>
                    </td>
                </tr>
            </ItemTemplate>
        </asp:Repeater>
    </tbody>
</table>

</asp:Content>
