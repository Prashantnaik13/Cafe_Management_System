using MySql.Data.MySqlClient;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Cafe_Website
{
    public partial class Menu : Page
    {
        string conStr = "server=localhost;uid=root;pwd=1234;database=cafe_website";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["search"] != null)
                {
                    string search = Request.QueryString["search"];
                    LoadMenu("", search);   // 🔍 SEARCH BY NAME
                }
                else
                {
                    LoadMenu();             // LOAD ALL
                }
            }
        }



        // ================= LOAD ALL PRODUCTS =================
        void LoadMenu(string category = "", string search = "")
        {
            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                string query = "SELECT * FROM products WHERE is_active = 1";

                if (!string.IsNullOrEmpty(category))
                {
                    query += " AND category = @cat";
                }

                if (!string.IsNullOrEmpty(search))
                {
                    query += " AND name LIKE @search";
                }

                MySqlCommand cmd = new MySqlCommand(query, con);

                if (!string.IsNullOrEmpty(category))
                {
                    cmd.Parameters.AddWithValue("@cat", category);
                }

                if (!string.IsNullOrEmpty(search))
                {
                    cmd.Parameters.AddWithValue("@search", "%" + search + "%");
                }

                MySqlDataAdapter da = new MySqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                MenuRepeater.DataSource = dt;
                MenuRepeater.DataBind();

                // No items message
                lblNoItems.Visible = dt.Rows.Count == 0;
            }
        }





        // ================= CATEGORY BUTTONS =================
        protected void ShowAll(object sender, EventArgs e)
        {
            LoadMenu();
        }

        protected void ShowCoffee(object sender, EventArgs e)
        {
            LoadMenu("Coffee");
        }

        protected void ShowPastries(object sender, EventArgs e)
        {
            LoadMenu("Pastries");
        }

        protected void ShowDrinks(object sender, EventArgs e)
        {
            LoadMenu("Drinks");
        }

        protected void ShowSnacks(object sender, EventArgs e)
        {
            LoadMenu("Snacks");
        }

        // ================= ADD TO CART / BUY NOW =================
        protected void MenuRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string[] data = e.CommandArgument.ToString().Split('|');

            int productId = Convert.ToInt32(data[0]);
            string name = data[1];
            decimal price = Convert.ToDecimal(data[2]);
            string imageUrl = data[3]; // ✅ ADD THIS

            // Get quantity textbox
            TextBox txtQty = (TextBox)e.Item.FindControl("txtQty");
            int qty = Convert.ToInt32(txtQty.Text);

            // Get or create cart
            List<CartItem> cart = Session["Cart"] as List<CartItem>;
            if (cart == null)
                cart = new List<CartItem>();

            if (e.CommandName == "AddToCart")
            {
                CartItem existing = cart.FirstOrDefault(x => x.ProductId == productId);

                if (existing != null)
                {
                    existing.Quantity += qty;
                }
                else
                {
                    cart.Add(new CartItem
                    {
                        ProductId = productId,
                        Name = name,
                        Price = price,
                        Quantity = qty,
                        ImageUrl = imageUrl   // ✅ STORE IMAGE
                    });
                }

                Session["Cart"] = cart;

                // refresh so cart count & UI update
                Response.Redirect(Request.RawUrl);
            }

            else if (e.CommandName == "BuyNow")
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("~/Login.aspx?returnUrl=Menu");
                    return;
                }

                cart.Clear();

                cart.Add(new CartItem
                {
                    ProductId = productId,
                    Name = name,
                    Price = price,
                    Quantity = qty,
                    ImageUrl = imageUrl   // ✅ STORE IMAGE
                });

                Session["Cart"] = cart;

                Response.Redirect("~/Checkout.aspx");
            }
        }










    }
}
