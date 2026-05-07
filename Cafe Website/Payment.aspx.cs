using System;

namespace Cafe_Website
{
    public partial class Payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                decimal amount = Convert.ToDecimal(Session["amount"]);
                lblAmount.Text = amount.ToString("0.00");

                // Razorpay uses paise
                hfAmount.Value = (amount * 100).ToString();
            }
        }
    }
}
