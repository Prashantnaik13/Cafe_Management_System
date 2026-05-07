using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Web.UI.WebControls;

public partial class ManageProducts : System.Web.UI.Page
{
    string cs = "server=localhost;uid=root;pwd=1234;database=cafe_website";

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadProducts();
    }

    void LoadProducts()
    {
        using (MySqlConnection con = new MySqlConnection(cs))
        {
            MySqlDataAdapter da = new MySqlDataAdapter("SELECT * FROM products", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            GridProducts.DataSource = dt;
            GridProducts.DataBind();
        }
    }

    protected void Save_Click(object sender, EventArgs e)
    {
        using (MySqlConnection con = new MySqlConnection(cs))
        {
            con.Open();
            MySqlCommand cmd;

            if (string.IsNullOrEmpty(hfId.Value))
            {
                cmd = new MySqlCommand(
                    "INSERT INTO products(name,price,category,description,image_url) VALUES(@n,@p,@c,@d,@i)", con);
            }
            else
            {
                cmd = new MySqlCommand(
                    "UPDATE products SET name=@n,price=@p,category=@c,description=@d,image_url=@i WHERE id=@id", con);
                cmd.Parameters.AddWithValue("@id", hfId.Value);
            }

            cmd.Parameters.AddWithValue("@n", txtName.Text);
            cmd.Parameters.AddWithValue("@p", txtPrice.Text);
            cmd.Parameters.AddWithValue("@c", ddlCategory.SelectedValue);
            cmd.Parameters.AddWithValue("@d", txtDesc.Text);
            cmd.Parameters.AddWithValue("@i", txtImage.Text);

            cmd.ExecuteNonQuery();
        }

        ClearForm();
        LoadProducts();
    }

    protected void GridProducts_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "DeleteRow")
        {
            using (MySqlConnection con = new MySqlConnection(cs))
            {
                con.Open();
                MySqlCommand cmd = new MySqlCommand(
                    "DELETE FROM products WHERE id=@id", con);
                cmd.Parameters.AddWithValue("@id", id);
                cmd.ExecuteNonQuery();
            }
            LoadProducts();
        }

        if (e.CommandName == "EditRow")
        {
            LoadProductForEdit(id);
        }
    }

    void LoadProductForEdit(int id)
    {
        using (MySqlConnection con = new MySqlConnection(cs))
        {
            con.Open();
            MySqlCommand cmd = new MySqlCommand(
                "SELECT name, price, description, image_url, category FROM products WHERE id=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            using (var dr = cmd.ExecuteReader())
            {
                if (dr.Read())
                {
                    txtName.Text = dr["name"].ToString();
                    txtPrice.Text = dr["price"].ToString();
                    txtDesc.Text = dr["description"].ToString();
                    txtImage.Text = dr["image_url"].ToString();
                    ddlCategory.SelectedValue = dr["category"].ToString();
                    hfId.Value = id.ToString();
                }
            }
        }
    }

    void ClearForm()
    {
        txtName.Text = "";
        txtPrice.Text = "";
        txtDesc.Text = "";
        txtImage.Text = "";
        ddlCategory.SelectedIndex = 0;
        hfId.Value = "";
    }
}
