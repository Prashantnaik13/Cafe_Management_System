using MySql.Data.MySqlClient;
using System;
using System.Data;

namespace Cafe_Website
{
    public partial class SupplierManagement : System.Web.UI.Page
    {
        string cs = "server=localhost;database=cafe_website;uid=root;pwd=1234;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadSuppliers();
        }

        void LoadSuppliers()
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                MySqlDataAdapter da = new MySqlDataAdapter("SELECT * FROM suppliers", con);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvSuppliers.DataSource = dt;
                gvSuppliers.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                MySqlCommand cmd;

                if (string.IsNullOrEmpty(hfSupplierId.Value))
                {
                    cmd = new MySqlCommand(@"INSERT INTO suppliers
                    (SupplierName, ContactPerson, Phone, Email, Address, City, State, GSTNumber, Status)
                    VALUES (@n,@c,@p,@e,@a,@ci,@s,@g,@st)", con);
                }
                else
                {
                    cmd = new MySqlCommand(@"UPDATE suppliers SET
                    SupplierName=@n, ContactPerson=@c, Phone=@p, Email=@e,
                    Address=@a, City=@ci, State=@s, GSTNumber=@g, Status=@st
                    WHERE SupplierId=@id", con);
                    cmd.Parameters.AddWithValue("@id", hfSupplierId.Value);
                }

                cmd.Parameters.AddWithValue("@n", txtName.Text);
                cmd.Parameters.AddWithValue("@c", txtContact.Text);
                cmd.Parameters.AddWithValue("@p", txtPhone.Text);
                cmd.Parameters.AddWithValue("@e", txtEmail.Text);
                cmd.Parameters.AddWithValue("@a", txtAddress.Text);
                cmd.Parameters.AddWithValue("@ci", txtCity.Text);
                cmd.Parameters.AddWithValue("@s", txtState.Text);
                cmd.Parameters.AddWithValue("@g", txtGST.Text);
                cmd.Parameters.AddWithValue("@st", ddlStatus.SelectedValue);

                cmd.ExecuteNonQuery();
            }

            Clear();
            LoadSuppliers();
        }

        protected void gvSuppliers_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditRow")
            {
                using (MySqlConnection con = new MySqlConnection(cs))
                {
                    con.Open();
                    MySqlCommand cmd = new MySqlCommand("SELECT * FROM suppliers WHERE SupplierId=@id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    MySqlDataReader r = cmd.ExecuteReader();
                    if (r.Read())
                    {
                        hfSupplierId.Value = id.ToString();
                        txtName.Text = r["SupplierName"].ToString();
                        txtContact.Text = r["ContactPerson"].ToString();
                        txtPhone.Text = r["Phone"].ToString();
                        txtEmail.Text = r["Email"].ToString();
                        txtAddress.Text = r["Address"].ToString();
                        txtCity.Text = r["City"].ToString();
                        txtState.Text = r["State"].ToString();
                        txtGST.Text = r["GSTNumber"].ToString();
                        ddlStatus.SelectedValue = r["Status"].ToString();
                    }
                }
            }
            else if (e.CommandName == "DeleteRow")
            {
                using (MySqlConnection con = new MySqlConnection(cs))
                {
                    con.Open();
                    MySqlCommand cmd = new MySqlCommand("DELETE FROM suppliers WHERE SupplierId=@id", con);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();
                }
                LoadSuppliers();
            }
        }

        void Clear()
        {
            hfSupplierId.Value = "";
            txtName.Text = txtContact.Text = txtPhone.Text = txtEmail.Text = "";
            txtAddress.Text = txtCity.Text = txtState.Text = txtGST.Text = "";
            ddlStatus.SelectedIndex = 0;
        }
    }
}
