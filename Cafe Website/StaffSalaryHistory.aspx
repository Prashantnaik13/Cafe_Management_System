<%@ Page Title="Salary History" Language="C#"
    MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true"
    CodeBehind="StaffSalaryHistory.aspx.cs"
    Inherits="Cafe_Website.StaffSalaryHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
    .card {
        background:#fff;
        padding:25px;
        border-radius:14px;
        box-shadow:0 8px 25px rgba(0,0,0,0.1);
        margin-bottom:25px;
    }

    .table {
        width:100%;
        border-collapse:collapse;
        background:#fff;
        border-radius:12px;
        overflow:hidden;
    }

    .table th {
        background:#2b1d17;
        color:#fff;
        padding:12px;
        text-align:center;
    }

    .table td {
        padding:10px;
        text-align:center;
        border-bottom:1px solid #eee;
    }

    .inc {
        color:#2e7d32;
        font-weight:600;
    }

    .dec {
        color:#c62828;
        font-weight:600;
    }
</style>

<h2>💰 Staff Salary History</h2>

<div class="card">
    <asp:GridView ID="gvHistory" runat="server"
        AutoGenerateColumns="False" CssClass="table">
        <Columns>
            <asp:BoundField DataField="FullName" HeaderText="Staff Name" />
            <asp:BoundField DataField="ChangeType" HeaderText="Type" />
            <asp:BoundField DataField="ChangeAmount" HeaderText="Change (₹)" />
            <asp:BoundField DataField="OldSalary" HeaderText="Old Salary (₹)" />
            <asp:BoundField DataField="NewSalary" HeaderText="New Salary (₹)" />
            <asp:BoundField DataField="ChangeDate" HeaderText="Date" />
        </Columns>
    </asp:GridView>
</div>

</asp:Content>
