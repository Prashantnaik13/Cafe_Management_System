<%@ Page Title="Manage Attendance" Language="C#"
    MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true"
    CodeBehind="ManageAttendance.aspx.cs"
    Inherits="Cafe_Website.ManageAttendance" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
    .card {
        background:#fff;
        padding:25px;
        border-radius:12px;
        box-shadow:0 8px 20px rgba(0,0,0,0.1);
        width:450px;
        margin-bottom:30px;
    }

    .input {
        width:100%;
        padding:10px;
        margin-bottom:12px;
        border-radius:6px;
        border:1px solid #ccc;
    }

    .btn {
        width:100%;
        background:#f4b400;
        border:none;
        padding:12px;
        border-radius:6px;
        font-weight:600;
        cursor:pointer;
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
        padding:10px;
    }

    .table td {
        padding:10px;
        border-bottom:1px solid #eee;
        text-align:center;
    }
</style>

<h2>📅 Manage Staff Attendance</h2>

<!-- MARK ATTENDANCE -->
<div class="card">
    <h4>Mark Attendance</h4>

    <asp:DropDownList ID="ddlStaff" runat="server" CssClass="input" />
    
    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="input">
        <asp:ListItem>Present</asp:ListItem>
        <asp:ListItem>Absent</asp:ListItem>
        <asp:ListItem>Leave</asp:ListItem>
    </asp:DropDownList>

    <asp:Button ID="btnMark" runat="server" Text="Mark Attendance"
        CssClass="btn" OnClick="MarkAttendance" />

    <asp:Label ID="lblMsg" runat="server" />
</div>

<!-- ATTENDANCE LIST -->
<asp:GridView ID="gvAttendance" runat="server"
    AutoGenerateColumns="False" CssClass="table">
    <Columns>
        <asp:BoundField DataField="FullName" HeaderText="Staff Name" />
        <asp:BoundField DataField="AttendanceDate" HeaderText="Date" />
        <asp:BoundField DataField="Status" HeaderText="Status" />
    </Columns>
</asp:GridView>

</asp:Content>
