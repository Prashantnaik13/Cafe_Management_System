<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/AdminMaster.master"
    AutoEventWireup="true" CodeBehind="Feedback.aspx.cs"
    Inherits="Cafe_Website.Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminContent" runat="server">

<style>
.page-title {
    font-size:28px;
    font-weight:800;
    margin-bottom:20px;
}

/* Force full width inside admin content */
.feedback-wrapper {
    width:100%;
}

/* Card full width */
.card {
    background:#fff;
    padding:25px 30px;
    border-radius:14px;
    box-shadow:0 4px 15px rgba(0,0,0,0.08);
    width:100%;
}

/* Toolbar in one row */
.toolbar {
    display:flex;
    align-items:center;
    gap:12px;
    margin-bottom:18px;
}

.input {
    flex:1;
    min-width:300px;
    padding:10px 12px;
    border:1px solid #ddd;
    border-radius:8px;
}

.dropdown {
    width:160px;
    padding:10px 12px;
    border:1px solid #ddd;
    border-radius:8px;
}

.btn-search {
    background:#f4b400;
    color:#2b1d17;
    border:none;
    padding:10px 22px;
    border-radius:8px;
    font-weight:600;
    cursor:pointer;
}

/* Grid */
.grid {
    width:100%;
    border-collapse:collapse;
    margin-top:15px;
    font-size:14px;
}

.grid th {
    background:#f4b400;
    color:#2b1d17;
    padding:12px;
    text-align:left;
}

.grid td {
    padding:12px;
    border-bottom:1px solid #eee;
    vertical-align:top;
}

.grid tr:hover {
    background:#fff8e1;
}

/* Badges */
.badge-new {
    background:#ffecb3;
    color:#8d6e00;
    padding:5px 12px;
    border-radius:20px;
    font-size:12px;
    font-weight:600;
}

.badge-replied {
    background:#c8e6c9;
    color:#256029;
    padding:5px 12px;
    border-radius:20px;
    font-size:12px;
    font-weight:600;
}

/* Buttons */
.btn-reply {
    background:#4caf50;
    color:#fff;
    border:none;
    padding:6px 12px;
    border-radius:6px;
    margin-bottom:4px;
    cursor:pointer;
}

.btn-delete {
    background:#e53935;
    color:#fff;
    border:none;
    padding:6px 12px;
    border-radius:6px;
    cursor:pointer;
}

/* Stars */
.star {
    color:#f4b400;
    font-size:16px;
    letter-spacing:1px;
}
.rating {
    text-align:center;
    margin:18px 0;
}

.rating-list {
    display:inline-block;
}

/* hide radio circles */
.rating-list input[type="radio"] {
    display:none;
}

/* style stars */
.rating-list label {
    font-size:30px;
    color:#ccc;
    margin:0 10px;   /* ⭐ this creates space */
    cursor:pointer;
    transition:0.2s;
}

/* checked star + all before it */
.rating-list input[type="radio"]:checked + label,
.rating-list label:hover,
.rating-list label:hover ~ label {
    color:#f4b400;
}


</style>

<h2 class="page-title">Customer Feedback</h2>

<div class="feedback-wrapper">
    <div class="card">


    <div class="toolbar">
        <asp:TextBox ID="txtSearch" runat="server"
            CssClass="input" placeholder="Search by name or message" />

        <div class="rating">
    <asp:RadioButtonList ID="rbRating" runat="server"
        RepeatDirection="Horizontal"
        RepeatLayout="Flow"
        CssClass="rating-list">
        <asp:ListItem Value="5">★</asp:ListItem>
        <asp:ListItem Value="4">★</asp:ListItem>
        <asp:ListItem Value="3">★</asp:ListItem>
        <asp:ListItem Value="2">★</asp:ListItem>
        <asp:ListItem Value="1">★</asp:ListItem>
    </asp:RadioButtonList>
</div>




        <asp:Button ID="btnSearch" runat="server"
            Text="Search" CssClass="btn-search"
            OnClick="btnSearch_Click" />
    </div>

    <asp:GridView ID="gvFeedback" runat="server" CssClass="grid"
        AutoGenerateColumns="false" AllowPaging="true" PageSize="8"
        OnPageIndexChanging="gvFeedback_PageIndexChanging"
        OnRowCommand="gvFeedback_RowCommand">

        <Columns>
            <asp:BoundField DataField="id" HeaderText="ID" />
            <asp:BoundField DataField="name" HeaderText="Name" />
            <asp:BoundField DataField="email" HeaderText="Email" />

            <asp:BoundField DataField="message" HeaderText="Message">
                <ItemStyle Width="35%" />
            </asp:BoundField>

            <asp:TemplateField HeaderText="Rating">
                <ItemTemplate>
                    <%# GetStars(Convert.ToInt32(Eval("rating"))) %>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Status">
                <ItemTemplate>
                    <span class='<%# Eval("status").ToString()=="New" ? "badge-new" : "badge-replied" %>'>
                        <%# Eval("status") %>
                    </span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Actions">
                <ItemTemplate>
                    <asp:Button ID="btnReply" runat="server" Text="Reply"
                        CssClass="btn-reply"
                        CommandName="Reply"
                        CommandArgument='<%# Eval("id") %>' />

                    <asp:Button ID="btnDelete" runat="server" Text="Delete"
                        CssClass="btn-delete"
                        CommandName="DeleteRow"
                        CommandArgument='<%# Eval("id") %>'
                        OnClientClick="return confirm('Delete this feedback?');" />
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>

</div>
    </div>

</asp:Content>
