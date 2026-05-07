<%@ Page Title="Reports" Language="C#" MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true" CodeBehind="Reports.aspx.cs"
    Inherits="Cafe_Website.Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
/* --- same CSS as yours, unchanged --- */
.page-title{
    font-size:28px;font-weight:800;margin-bottom:25px;color:#2b1d17;
}
.reports-wrapper{max-width:1200px;margin:0 auto;padding:10px 10px 40px;}
.summary{display:grid;grid-template-columns:repeat(5,1fr);gap:20px;margin-bottom:30px;}
.summary .card{
    background:linear-gradient(135deg,#ffb703,#f77f00);
    color:#2b1d17;padding:20px;border-radius:14px;
    box-shadow:0 6px 18px rgba(0,0,0,0.15);min-height:100px;
}
.card{background:#fff;padding:25px;border-radius:14px;
    box-shadow:0 4px 15px rgba(0,0,0,0.08);margin-bottom:25px;width:100%;
}
.filters{display:grid;grid-template-columns:repeat(4,1fr);gap:15px;align-items:end;}
label{font-weight:600;margin-bottom:6px;display:block;}
.input{width:100%;padding:10px;border:1px solid #ddd;border-radius:8px;}
.btn{padding:10px 16px;border:none;border-radius:8px;cursor:pointer;font-weight:600;}
.btn-primary{background:#f4b400;color:#2b1d17;}
.btn-success{background:#2e7d32;color:#fff;}
.btn-info{background:#0288d1;color:#fff;}
.table-wrap{width:100%;overflow-x:auto;}
.grid{width:100%;min-width:1100px;border-collapse:collapse;}
.grid th{background:#f4b400;padding:12px;text-align:left;}
.grid td{padding:10px;border-bottom:1px solid #eee;word-break:break-word;}
.actions{margin-top:15px;display:flex;gap:10px;}
</style>

<h2 class="page-title">Reports</h2>

<div class="reports-wrapper">

<!-- SUMMARY -->
<div class="summary">
    <div class="card">
        <h4>Total Orders</h4>
        <h2><asp:Label ID="lblOrders" runat="server" /></h2>
    </div>
    <div class="card">
        <h4>Total Revenue</h4>
        <h2>₹ <asp:Label ID="lblRevenue" runat="server" /></h2>
    </div>
    <div class="card">
        <h4>Suppliers</h4>
        <h2><asp:Label ID="lblSuppliers" runat="server" /></h2>
    </div>
    <div class="card">
        <h4>Users</h4>
        <h2><asp:Label ID="lblUsers" runat="server" /></h2>
    </div>
    <div class="card">
        <h4>Feedbacks</h4>
        <h2><asp:Label ID="lblFeedbacks" runat="server" /></h2>
    </div>
</div>

<!-- FILTER -->
<div class="card">
<h3>Filter Reports</h3>
<div class="filters">
    <div>
        <label>From Date</label>
        <asp:TextBox ID="txtFrom" runat="server" CssClass="input" TextMode="Date" />
    </div>
    <div>
        <label>To Date</label>
        <asp:TextBox ID="txtTo" runat="server" CssClass="input" TextMode="Date" />
    </div>
    <div>
        <label>Type</label>
        <asp:DropDownList ID="ddlType" runat="server" CssClass="input">
            <asp:ListItem Text="Orders" />
            <asp:ListItem Text="Suppliers" />
            <asp:ListItem Text="Staff" />
            <asp:ListItem Text="Users" />
            <asp:ListItem Text="Feedback" /> 
        </asp:DropDownList>
    </div>
    <div>
        <asp:Button ID="btnGenerate" runat="server" Text="Generate"
            CssClass="btn btn-primary" OnClick="btnGenerate_Click" />
    </div>
</div>
</div>

<!-- REPORT GRID -->
<div class="card">
<h3><asp:Label ID="lblReportTitle" runat="server" Text="Order Report" /></h3>

<div class="table-wrap">
    <asp:GridView ID="gvReports" runat="server" CssClass="grid"
        AutoGenerateColumns="true" />
</div>

<div class="actions">
    <asp:Button ID="btnExcel" runat="server" Text="Export Excel"
        CssClass="btn btn-success" OnClick="btnExcel_Click" />
    <asp:Button ID="btnPdf" runat="server" Text="Export PDF"
        CssClass="btn btn-info" OnClick="btnPdf_Click" />
</div>
</div>

</div>
</asp:Content>
