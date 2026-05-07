using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Cafe_Website
{
    public partial class Orders : Page
    {
        string cs = "server=localhost;uid=root;pwd=1234;database=cafe_website";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                string query = @"
                    SELECT 
                        order_id,
                        customer_name,
                        total_amount,
                        status,
                        DATE_FORMAT(created_at,'%d %b %Y %h:%i %p') AS created_at
                    FROM orders
                    ORDER BY order_id ASC";

                MySqlDataAdapter da = new MySqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                OrdersGrid.DataSource = dt;
                OrdersGrid.DataBind();
            }
        }

        protected void OrdersGrid_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            // SAFETY CHECK
            if (e.CommandArgument == null) return;

            int orderId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "ViewOrder")
            {
                // 🔍 Redirect to order details page
                Response.Redirect("ViewOrder.aspx?orderId=" + orderId);
            }
            else if (e.CommandName == "NextStatus")
            {
                UpdateOrderStatus(orderId);
            }
            else if (e.CommandName == "DeleteOrder")
            {
                DeleteOrder(orderId);
            }

            LoadOrders(); // Refresh grid
        }

        private void UpdateOrderStatus(int orderId)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                string query = @"
                    UPDATE orders
                    SET status = CASE
                        WHEN status = 'Unpaid' THEN 'Paid'
                        WHEN status = 'Paid' THEN 'Cancelled'
                        WHEN status = 'Cancelled' THEN 'Unpaid'
                        ELSE status
                    END
                    WHERE order_id = @id";

                MySqlCommand cmd = new MySqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", orderId);
                cmd.ExecuteNonQuery();
            }
        }

        private void DeleteOrder(int orderId)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();

                MySqlCommand cmd = new MySqlCommand(
                    "DELETE FROM orders WHERE order_id = @id", con);
                cmd.Parameters.AddWithValue("@id", orderId);
                cmd.ExecuteNonQuery();
            }
        }
    }
}
