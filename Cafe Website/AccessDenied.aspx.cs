using System;

namespace Cafe_Website
{
    public partial class AccessDenied : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (txtUser.Text == "owner" && txtPass.Text == "1234")
            {
                Session["Role"] = "Owner";
                Session["Username"] = "owner";

                // 🔥 Redirect directly to Manage Staff
                Response.Redirect("ManageStaff.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid owner credentials!";
            }
        }

    }
}
