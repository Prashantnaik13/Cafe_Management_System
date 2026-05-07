using MySql.Data.MySqlClient;
using System;
using System.Web.UI;

namespace WebApplication1
{
    public partial class RazorpayPayment : Page
    {
        string conStr = "server=localhost;database=cafe_website;uid=root;pwd=1234;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["OrderId"] == null && Request.QueryString["orderId"] != null)
                {
                    Session["OrderId"] = Convert.ToInt32(Request.QueryString["orderId"]);
                }

                if (Session["OrderId"] == null)
                {
                    Response.Redirect("Home.aspx");
                    return;
                }

                LoadOrderSummary(Convert.ToInt32(Session["OrderId"]));
            }
        }

        void LoadOrderSummary(int orderId)
        {
            decimal subtotal = GetOrderSubtotal(orderId);
            decimal serviceCharge = 40;
            decimal total = subtotal + serviceCharge;

            lblSubtotal.Text = subtotal.ToString("0.00");
            lblService.Text = serviceCharge.ToString("0.00");
            lblTotal.Text = total.ToString("0.00");
        }

        decimal GetOrderSubtotal(int orderId)
        {
            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                con.Open();
                MySqlCommand cmd = new MySqlCommand(
                    "SELECT IFNULL(SUM(price * quantity),0) FROM order_items WHERE order_id=@id",
                    con);
                cmd.Parameters.AddWithValue("@id", orderId);
                return Convert.ToDecimal(cmd.ExecuteScalar());
            }
        }

        protected void PaymentModeChanged(object sender, EventArgs e)
        {
            pnlUPI.Visible = rbUPI.Checked;
            pnlCard.Visible = rbCard.Checked;
        }

        protected void btnCardPay_Click(object sender, EventArgs e)
        {
            CompletePayment(Convert.ToInt32(Session["OrderId"]));
        }

        protected void btnUPIPay_Click(object sender, EventArgs e)
        {
            CompletePayment(Convert.ToInt32(Session["OrderId"]));
        }

        protected void btnComplete_Click(object sender, EventArgs e)
        {
            CompletePayment(Convert.ToInt32(Session["OrderId"]));
        }

        void CompletePayment(int orderId)
        {
            decimal subtotal = GetOrderSubtotal(orderId);
            decimal total = subtotal + 40;

            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                con.Open();
                MySqlCommand cmd = new MySqlCommand(
                    "UPDATE orders SET total_amount=@total, status='Paid' WHERE order_id=@id",
                    con);
                cmd.Parameters.AddWithValue("@total", total);
                cmd.Parameters.AddWithValue("@id", orderId);
                cmd.ExecuteNonQuery();
            }

            Session.Remove("Cart");
            Session.Remove("OrderId");

            Response.Redirect("OrderSuccess.aspx?orderId=" + orderId);
        }
    }
}
