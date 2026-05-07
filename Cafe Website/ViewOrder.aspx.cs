using MySql.Data.MySqlClient;
using System;
using System.Data;

namespace Cafe_Website   // ✅ MUST match Inherits
{
    public partial class ViewOrder : System.Web.UI.Page
    {
        string cs = "server=localhost;database=cafe_website;uid=root;pwd=1234;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["orderId"] == null)
                    Response.Redirect("Orders.aspx");

                int orderId = Convert.ToInt32(Request.QueryString["orderId"]);
                LoadOrder(orderId);
                LoadItems(orderId);
            }
        }

        void LoadOrder(int orderId)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                MySqlCommand cmd = new MySqlCommand(
                    "SELECT customer_name, total_amount, status, created_at FROM orders WHERE order_id=@id", con);
                cmd.Parameters.AddWithValue("@id", orderId);

                con.Open();
                var r = cmd.ExecuteReader();
                if (r.Read())
                {
                    lblOrderInfo.Text = $"<b>Order ID:</b> {orderId} <br/>" +
                                        $"<b>Customer:</b> {r["customer_name"]}<br/>" +
                                        $"<b>Total:</b> ₹{r["total_amount"]}<br/>" +
                                        $"<b>Status:</b> {r["status"]}<br/>" +
                                        $"<b>Date:</b> {r["created_at"]}<br/><br/>";
                }
            }
        }

        void LoadItems(int orderId)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                MySqlDataAdapter da = new MySqlDataAdapter(
                @"SELECT product_name AS item_name,
                 quantity,
                 price,
                 (quantity * price) AS total
          FROM order_items
          WHERE order_id = @id", con);

                da.SelectCommand.Parameters.AddWithValue("@id", orderId);

                DataTable dt = new DataTable();
                da.Fill(dt);

                gvItems.DataSource = dt;
                gvItems.DataBind();
            }
        }

    }
}
