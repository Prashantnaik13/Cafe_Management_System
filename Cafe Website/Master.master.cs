using System;

namespace Cafe_Website
{
    public partial class Master : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Cart count
                lblCartCount.Text = CartHelper.GetCartCount().ToString();

                if (Session["UserID"] != null)
                {
                    lnkLogin.Visible = false;
                    lnkLogout.Visible = true;
                }
                else
                {
                    lnkLogin.Visible = true;
                    lnkLogout.Visible = false;
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string q = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(q))
                Response.Redirect("~/Menu.aspx?search=" + Server.UrlEncode(q));
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Home.aspx");
        }
    }
}
