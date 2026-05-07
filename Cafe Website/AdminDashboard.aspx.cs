using MySql.Data.MySqlClient;
using System;
using System.Data;

namespace Cafe_Website
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string conStr = "server=localhost;uid=root;pwd=1234;database=cafe_website";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSummaryCards();
                LoadRecentOrders();
            }
        }

        // ================================
        // DASHBOARD SUMMARY NUMBERS
        // ================================
        private void LoadSummaryCards()
        {
            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                con.Open();

                // Total Users
                MySqlCommand cmdUsers = new MySqlCommand("SELECT COUNT(*) FROM users", con);
                lblUsers.Text = cmdUsers.ExecuteScalar().ToString();

                // Total Orders
                MySqlCommand cmdOrders = new MySqlCommand("SELECT COUNT(*) FROM orders", con);
                lblOrders.Text = cmdOrders.ExecuteScalar().ToString();

                // Total Revenue
                MySqlCommand cmdRevenue = new MySqlCommand("SELECT COALESCE(SUM(total_amount),0) FROM orders", con);
                decimal revenue = Convert.ToDecimal(cmdRevenue.ExecuteScalar());
                lblRevenue.Text = revenue.ToString("N2");

                // Total Menu Items
                MySqlCommand cmdMenu = new MySqlCommand("SELECT COUNT(*) FROM products", con);
                lblMenu.Text = cmdMenu.ExecuteScalar().ToString();
            }
        }


        // ================================
        // RECENT ORDERS TABLE
        // ================================
        private void LoadRecentOrders()
        {
            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                string query = @"SELECT 
                    order_id,
                    customer_name,
                    email,
                    total_amount,
                    status,
                    created_at
                 FROM orders
                 ORDER BY order_id DESC
                 LIMIT 5";

                MySqlDataAdapter da = new MySqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                RecentOrdersRepeater.DataSource = dt;
                RecentOrdersRepeater.DataBind();
            }
        }
    }
}
