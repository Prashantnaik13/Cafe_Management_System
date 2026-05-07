using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using Cafe_Website;

namespace WebApplication1
{
    public partial class Checkout : Page
    {
        string conStr = "server=localhost;uid=root;pwd=1234;database=cafe_website";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadTotal();
            }
        }

        // =========================
        // PLACE ORDER → GO TO PAYMENT
        // =========================
        protected void btnPayment_Click(object sender, EventArgs e)
        {
            var cart = Session["Cart"] as List<CartItem>;
            if (cart == null || cart.Count == 0)
            {
                lblMsg.Text = "Cart is empty!";
                return;
            }

            int orderId = SaveOrder();
            Session["OrderId"] = orderId;

            Response.Redirect("RazorpayPayment.aspx?orderId=" + orderId);
        }

        // =========================
        // SAVE ORDER (PENDING)
        // =========================
        int SaveOrder()
        {
            int orderId = 0;
            decimal total = GetCartTotal();

            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                con.Open();

                string orderQuery = @"
                INSERT INTO orders
                (customer_name, email, phone, address, total_amount, status, created_at)
                VALUES
                (@name,@email,@phone,@address,@total,'Pending',NOW());
                SELECT LAST_INSERT_ID();";

                using (MySqlCommand cmd = new MySqlCommand(orderQuery, con))
                {
                    cmd.Parameters.AddWithValue("@name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@address", txtAddress.Text.Trim());
                    cmd.Parameters.AddWithValue("@total", total);

                    orderId = Convert.ToInt32(cmd.ExecuteScalar());
                }

                // INSERT ORDER ITEMS
                var cart = Session["Cart"] as List<CartItem>;
                foreach (var item in cart)
                {
                    string itemQuery = @"
                    INSERT INTO order_items
                    (order_id, product_name, price, quantity)
                    VALUES
                    (@oid,@name,@price,@qty)";

                    using (MySqlCommand itemCmd = new MySqlCommand(itemQuery, con))
                    {
                        itemCmd.Parameters.AddWithValue("@oid", orderId);
                        itemCmd.Parameters.AddWithValue("@name", item.Name);
                        itemCmd.Parameters.AddWithValue("@price", item.Price);
                        itemCmd.Parameters.AddWithValue("@qty", item.Quantity);
                        itemCmd.ExecuteNonQuery();
                    }
                }
            }

            return orderId;
        }

        // =========================
        // CART TOTAL
        // =========================
        decimal GetCartTotal()
        {
            decimal total = 0;
            var cart = Session["Cart"] as List<CartItem>;

            if (cart != null)
            {
                total = cart.Sum(x => x.Price * x.Quantity);
            }

            return total;
        }

        // =========================
        // SHOW TOTAL ON CHECKOUT UI
        // =========================
        void LoadTotal()
        {
            var cart = Session["Cart"] as List<CartItem>;
            if (cart == null || cart.Count == 0)
            {
                Response.Redirect("Menu.aspx");
                return;
            }

            decimal total = cart.Sum(x => x.Price * x.Quantity);
            lblTotal.Text = "Total Amount: ₹" + total.ToString("0.00");
        }
    }
}
