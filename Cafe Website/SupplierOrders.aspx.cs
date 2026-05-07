using MySql.Data.MySqlClient;
using System;
using System.Configuration;
using System.Data;

namespace Cafe_Website
{
    public partial class SupplierOrders : System.Web.UI.Page
    {
        string conStr = "server=localhost;database=cafe_website;uid=root;pwd=1234;";
        //string conStr = ConfigurationManager.ConnectionStrings["MyConn"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        void LoadOrders()
        {
            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                string q = @"SELECT OrderId, SupplierName, ItemName, Quantity, 
                                    TotalAmount, Status, OrderDate, ItemImage 
                             FROM supplier_orders 
                             ORDER BY OrderId DESC";
                MySqlDataAdapter da = new MySqlDataAdapter(q, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvSupplierOrders.DataSource = dt;
                gvSupplierOrders.DataBind();
            }
        }

        // ✅ CREATE ORDER USING IMAGE URL
        protected void btnCreate_Click(object sender, EventArgs e)
        {
            string imgPath = txtImageUrl.Text.Trim(); // from URL textbox

            DateTime orderDate = DateTime.Now;
            if (!string.IsNullOrEmpty(txtOrderDate.Text))
                orderDate = Convert.ToDateTime(txtOrderDate.Text);

            using (MySqlConnection con = new MySqlConnection(conStr))
            {
                con.Open();
                MySqlCommand cmd = new MySqlCommand(
                    @"INSERT INTO supplier_orders 
                      (SupplierName, ItemName, Quantity, TotalAmount, Status, ItemImage, OrderDate) 
                      VALUES (@s,@i,@q,@a,'Pending',@img,@dt)", con);

                cmd.Parameters.AddWithValue("@s", txtSupplier.Text.Trim());
                cmd.Parameters.AddWithValue("@i", txtItem.Text.Trim());
                cmd.Parameters.AddWithValue("@q", txtQty.Text.Trim());
                cmd.Parameters.AddWithValue("@a", txtAmount.Text.Trim());
                cmd.Parameters.AddWithValue("@img", imgPath);
                cmd.Parameters.AddWithValue("@dt", orderDate);

                cmd.ExecuteNonQuery();
            }

            // clear form
            txtSupplier.Text = txtItem.Text = txtQty.Text = txtAmount.Text = txtOrderDate.Text = txtImageUrl.Text = "";
            imgPreview.ImageUrl = "";

            LoadOrders();
        }

        // ✅ PREVIEW IMAGE FROM URL
        protected void txtImageUrl_TextChanged(object sender, EventArgs e)
        {
            imgPreview.ImageUrl = txtImageUrl.Text.Trim();
        }

        // ✅ UPDATE / DELETE
        protected void gvSupplierOrders_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int orderId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "UpdateStatus")
            {
                int rowIndex = ((System.Web.UI.WebControls.GridViewRow)
                    ((System.Web.UI.Control)e.CommandSource).NamingContainer).RowIndex;

                var ddl = (System.Web.UI.WebControls.DropDownList)
                    gvSupplierOrders.Rows[rowIndex].FindControl("ddlStatus");

                string status = ddl.SelectedValue;

                using (MySqlConnection con = new MySqlConnection(conStr))
                {
                    con.Open();
                    MySqlCommand cmd = new MySqlCommand(
                        "UPDATE supplier_orders SET Status=@st WHERE OrderId=@id", con);
                    cmd.Parameters.AddWithValue("@st", status);
                    cmd.Parameters.AddWithValue("@id", orderId);
                    cmd.ExecuteNonQuery();
                }
                LoadOrders();
            }

            if (e.CommandName == "DeleteOrder")
            {
                using (MySqlConnection con = new MySqlConnection(conStr))
                {
                    con.Open();
                    MySqlCommand cmd = new MySqlCommand(
                        "DELETE FROM supplier_orders WHERE OrderId=@id", con);
                    cmd.Parameters.AddWithValue("@id", orderId);
                    cmd.ExecuteNonQuery();
                }
                LoadOrders();
            }
        }
    }
}
