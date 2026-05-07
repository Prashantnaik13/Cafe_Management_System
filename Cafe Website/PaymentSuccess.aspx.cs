using System;
using System.Web.UI;

namespace WebApplication1
{
    public partial class PaymentSuccess : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Read from query string
                lblOrderId.Text = Request.QueryString["orderId"] ?? "N/A";
                lblPaymentId.Text = Request.QueryString["paymentId"] ?? "N/A";
                lblTotal.Text = Request.QueryString["total"] ?? "0.00";
            }
        }

        protected void btnReceipt_Click(object sender, EventArgs e)
        {
            // TODO: generate PDF
        }

        protected void btnView_Click(object sender, EventArgs e)
        {
            Response.Redirect("ViewOrders.aspx");
        }

        protected void btnShop_Click(object sender, EventArgs e)
        {
            Response.Redirect("Menu.aspx");
        }
    }
}
