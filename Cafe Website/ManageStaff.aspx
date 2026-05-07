<%@ Page Title="Manage Products" Language="C#"
    MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true"
    CodeBehind="ManageStaff.aspx.cs"
    Inherits="ManageStaff" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">
   

<style>
/* PAGE */
h2 {
    font-size: 28px;
    font-weight: 700;
    color: #2b1d17;
}

/* CARD */
.card {
    background: #ffffff;
    padding: 25px 30px;
    border-radius: 14px;
    width: 460px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.12);
}

/* INPUTS */
.input {
    width: 100%;
    padding: 12px;
    margin-bottom: 12px;
    border-radius: 8px;
    border: 1px solid #ddd;
    font-size: 14px;
}

/* ADD BUTTON */
.btn {
    width: 100%;
    background: linear-gradient(135deg, #f4b400, #ff9800);
    border: none;
    padding: 13px;
    border-radius: 10px;
    font-weight: 600;
    cursor: pointer;
}

.btn:hover {
    background: linear-gradient(135deg, #ff9800, #f4b400);
}

/* TABLE */
.table {
    width: 100%;
    border-collapse: separate;
    border-spacing: 0 10px;
}

.table th {
    background: #f1b800;
    color: ThreeDDarkShadow;
    padding: 12px;
}

.table td {
    background: white;
    padding: 12px;
}

.table tr:hover td {
    background: #fff8e6;
}

/* ACTION BUTTONS */
.btn-green {
    background: #4CAF50;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    border: none;
    font-weight: 600;
    cursor: pointer;
}

.btn-red {
    background: #f44336;
    color: white;
    padding: 6px 12px;
    border-radius: 6px;
    border: none;
    font-weight: 600;
    cursor: pointer;
}
/* Common action button */
.action-btn {
    border: none;
    padding: 8px 16px;
    border-radius: 25px;
    font-size: 13px;
    font-weight: 600;
    cursor: pointer;
    margin: 2px;
    transition: all 0.25s ease;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
    color: #fff;
    min-width: 120px;
}
.action-wrap {
    display: flex;
    gap: 8px;
    justify-content: center;
    align-items: center;
    flex-wrap: wrap;
}

/* Edit button */
.edit-btn {
    background: linear-gradient(135deg, #007bff, #4da3ff);
}

.edit-btn:hover {
    background: linear-gradient(135deg, #0056b3, #2f8cff);
    transform: translateY(-2px) scale(1.03);
    box-shadow: 0 6px 14px rgba(0,123,255,0.5);
}


/* Increment button */
.inc-btn {
    background: linear-gradient(135deg, #28a745, #5dd879);
}

.inc-btn:hover {
    background: linear-gradient(135deg, #218838, #3ccf65);
    transform: translateY(-2px) scale(1.03);
    box-shadow: 0 6px 14px rgba(40,167,69,0.5);
}

/* Decrement button */
.dec-btn {
    background: linear-gradient(135deg, #dc3545, #ff6b6b);
}

.dec-btn:hover {
    background: linear-gradient(135deg, #c82333, #ff4d4d);
    transform: translateY(-2px) scale(1.03);
    box-shadow: 0 6px 14px rgba(220,53,69,0.5);
}
/* Delete button */
.del-btn {
    background: linear-gradient(135deg, #ff1744, #ff5252);
}

.del-btn:hover {
    background: linear-gradient(135deg, #d50000, #ff1744);
    transform: translateY(-2px) scale(1.03);
    box-shadow: 0 6px 14px rgba(255,23,68,0.5);
}

/* Click effect */
.action-btn:active {
    transform: scale(0.95);
    box-shadow: 0 3px 8px rgba(0,0,0,0.25);
}


.btn-green:hover { background: #43a047; }
.btn-red:hover { background: #e53935; }

/* SMOOTH EFFECT */
* {
    transition: all 0.2s ease-in-out;
}
</style>


<h2 style="margin-bottom:20px;">👨‍🍳 Manage Staff</h2>

<!-- ADD STAFF -->
<div class="card">
    <h4>Add New Staff</h4>

    <asp:TextBox ID="txtName" runat="server" placeholder="Full Name" CssClass="input" />

    <asp:TextBox ID="txtEmail" runat="server" placeholder="Email Address" CssClass="input" />

    <asp:TextBox ID="txtPhone" runat="server" placeholder="Phone Number" CssClass="input" />

    <asp:TextBox ID="txtAddress" runat="server" placeholder="Address"
        TextMode="MultiLine" Rows="2" CssClass="input" />
    <asp:HiddenField ID="hfStaffId" runat="server" />


    <asp:DropDownList ID="ddlDesignation" runat="server" CssClass="input">
        <asp:ListItem>Barista</asp:ListItem>
        <asp:ListItem>Pastry Chef</asp:ListItem>
        <asp:ListItem>Waiter / Server</asp:ListItem>
        <asp:ListItem>Café Manager</asp:ListItem>
        <asp:ListItem>Cleaner / Helper</asp:ListItem>
    </asp:DropDownList>

    <asp:TextBox ID="txtDateJoined" runat="server" TextMode="Date" CssClass="input" />

   <asp:Button ID="btnAddStaff" runat="server"
    Text="Add Staff" CssClass="btn"
    OnClick="btnAddStaff_Click" />

<asp:Button ID="btnUpdateStaff" runat="server"
    Text="Update Staff" CssClass="btn"
    Visible="false"
    OnClick="btnUpdateStaff_Click" />

</div>


<br />

<!-- STAFF LIST -->
<asp:GridView ID="gvStaff" runat="server" AutoGenerateColumns="False" CssClass="table">
    <Columns>
        <asp:BoundField DataField="StaffID" HeaderText="ID" />
        <asp:BoundField DataField="FullName" HeaderText="Name" />
        <asp:BoundField DataField="Designation" HeaderText="Designation" />
        <asp:BoundField DataField="MonthlySalary" HeaderText="Salary (₹)" />
<asp:BoundField DataField="DateJoined" HeaderText="Joined On"
    DataFormatString="{0:dd-MM-yyyy}" HtmlEncode="false" />
        <asp:BoundField DataField="Email" HeaderText="Email" />
<asp:BoundField DataField="Phone" HeaderText="Phone" />
<asp:BoundField DataField="Address" HeaderText="Address" />

<asp:TemplateField HeaderText="Actions">
    <ItemTemplate>
        <div class="action-wrap">
            <asp:Button Text=" Increment" runat="server"
                CommandArgument='<%# Eval("StaffID") %>'
                OnClick="IncreaseSalary" CssClass="action-btn inc-btn" />
            <asp:Button Text=" Decrement" runat="server"
                CommandArgument='<%# Eval("StaffID") %>'
                OnClick="DecreaseSalary" CssClass="action-btn dec-btn" />
             <asp:Button Text=" Edit" runat="server"
     CommandArgument='<%# Eval("StaffID") %>'
     OnClick="EditStaff" CssClass="action-btn edit-btn" />

             <asp:Button Text="Delete" runat="server"
            CommandArgument='<%# Eval("StaffID") %>'
            OnClick="DeleteStaff"
            CssClass="action-btn del-btn"
            OnClientClick="return confirm('Are you sure you want to delete this staff member?');" />
        </div>
    </ItemTemplate>
</asp:TemplateField>

    </Columns>
</asp:GridView>

</asp:Content>
