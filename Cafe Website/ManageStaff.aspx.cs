using MySql.Data.MySqlClient;
using System;
using System.Data;
using System.Web.UI.WebControls;

public partial class ManageStaff : System.Web.UI.Page
{
    string cs = "server=localhost;database=cafe_website;uid=root;pwd=1234;";
    string conStr = "server=localhost;uid=root;pwd=1234;database=cafe_website";



    protected void Page_Load(object sender, EventArgs e)
    {
        // 🔐 OWNER-ONLY ACCESS CHECK
        if (Session["Role"] == null || Session["Role"].ToString() != "Owner")
        {
            Response.Redirect("AccessDenied.aspx");
        }

        if (!IsPostBack)
        {
            LoadStaff();
        }
    }
    protected void LoadStaff()
    {
        using (MySqlConnection con = new MySqlConnection(cs))
        {
            MySqlDataAdapter da = new MySqlDataAdapter("SELECT * FROM Staff", con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            gvStaff.DataSource = dt;
            gvStaff.DataBind();
        }
    }

    protected void btnAddStaff_Click(object sender, EventArgs e)
    {
        using (MySqlConnection con = new MySqlConnection(conStr))
        {
            con.Open();

            string query = @"
        INSERT INTO staff
        (FullName, Email, Phone, Address, Designation, DateJoined, MonthlySalary)
        VALUES
        (@name, @email, @phone, @address, @desig, @date, 10000)";

            MySqlCommand cmd = new MySqlCommand(query, con);
            cmd.Parameters.AddWithValue("@name", txtName.Text);
            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@phone", txtPhone.Text);
            cmd.Parameters.AddWithValue("@address", txtAddress.Text);
            cmd.Parameters.AddWithValue("@desig", ddlDesignation.SelectedValue);
            cmd.Parameters.AddWithValue("@date", txtDateJoined.Text);

            cmd.ExecuteNonQuery();
        }

        LoadStaff();   // refresh grid
    }


    decimal GetSalaryByDesignation(string des)
    {
        switch (des)
        {
            case "Barista": return 12000;
            case "Pastry Chef": return 18000;
            case "Waiter / Server": return 10000;
            case "Café Manager": return 30000;
            case "Cleaner / Helper": return 8000;
            default: return 10000;
        }
    }
    protected void btnUpdateStaff_Click(object sender, EventArgs e)
    {
        int staffId = Convert.ToInt32(hfStaffId.Value);

        using (MySqlConnection con = new MySqlConnection(conStr))
        {
            con.Open();
            string q = @"UPDATE staff SET 
                        FullName=@name,
                        Email=@mail,
                        Phone=@phone,
                        Address=@addr,
                        Designation=@des,
                        DateJoined=@date
                     WHERE StaffID=@id";

            MySqlCommand cmd = new MySqlCommand(q, con);
            cmd.Parameters.AddWithValue("@name", txtName.Text);
            cmd.Parameters.AddWithValue("@mail", txtEmail.Text);
            cmd.Parameters.AddWithValue("@phone", txtPhone.Text);
            cmd.Parameters.AddWithValue("@addr", txtAddress.Text);
            cmd.Parameters.AddWithValue("@des", ddlDesignation.SelectedValue);
            cmd.Parameters.AddWithValue("@date", txtDateJoined.Text);
            cmd.Parameters.AddWithValue("@id", staffId);
            cmd.ExecuteNonQuery();
        }

        ClearForm();
        LoadStaff();
    }
    void ClearForm()
    {
        txtName.Text = txtEmail.Text = txtPhone.Text = txtAddress.Text = "";
        txtDateJoined.Text = "";
        ddlDesignation.SelectedIndex = 0;
        hfStaffId.Value = "";

        btnAddStaff.Visible = true;
        btnUpdateStaff.Visible = false;
    }

    protected void EditStaff(object sender, EventArgs e)
    {
        int staffId = Convert.ToInt32(((Button)sender).CommandArgument);

        using (MySqlConnection con = new MySqlConnection(conStr))
        {
            con.Open();
            string q = "SELECT * FROM staff WHERE StaffID=@id";
            MySqlCommand cmd = new MySqlCommand(q, con);
            cmd.Parameters.AddWithValue("@id", staffId);

            var r = cmd.ExecuteReader();
            if (r.Read())
            {
                hfStaffId.Value = staffId.ToString();
                txtName.Text = r["FullName"].ToString();
                txtEmail.Text = r["Email"].ToString();
                txtPhone.Text = r["Phone"].ToString();
                txtAddress.Text = r["Address"].ToString();
                ddlDesignation.SelectedValue = r["Designation"].ToString();
                txtDateJoined.Text = Convert.ToDateTime(r["DateJoined"]).ToString("yyyy-MM-dd");

                btnAddStaff.Visible = false;
                btnUpdateStaff.Visible = true;
            }
        }
    }
    protected void DeleteStaff(object sender, EventArgs e)
    {
        Button btn = (Button)sender;
        int staffId = Convert.ToInt32(btn.CommandArgument);

        using (MySqlConnection con = new MySqlConnection(conStr))
        {
            con.Open();

            string query = "DELETE FROM staff WHERE StaffID=@id";
            MySqlCommand cmd = new MySqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", staffId);
            cmd.ExecuteNonQuery();
        }

        LoadStaff(); // refresh grid after delete
    }


    protected void IncreaseSalary(object sender, EventArgs e)
    {
        Button btn = (Button)sender;
        int staffId = Convert.ToInt32(btn.CommandArgument);

        using (MySqlConnection con = new MySqlConnection(cs))
        {
            con.Open();

            // 1️⃣ Get current salary
            MySqlCommand get = new MySqlCommand(
                "SELECT MonthlySalary FROM staff WHERE StaffID=@id", con);
            get.Parameters.AddWithValue("@id", staffId);

            decimal oldSalary = Convert.ToDecimal(get.ExecuteScalar());

            // 2️⃣ Calculate new salary
            decimal change = 1000; // increment amount
            decimal newSalary = oldSalary + change;

            // 3️⃣ Update staff salary
            MySqlCommand update = new MySqlCommand(
                "UPDATE staff SET MonthlySalary=@new WHERE StaffID=@id", con);
            update.Parameters.AddWithValue("@new", newSalary);
            update.Parameters.AddWithValue("@id", staffId);
            update.ExecuteNonQuery();

            // 4️⃣ Insert salary history
            MySqlCommand history = new MySqlCommand(
            @"INSERT INTO staffsalaryhistory
          (StaffID, ChangeAmount, OldSalary, NewSalary, ChangeType, ChangeDate)
          VALUES (@sid, @amt, @old, @new, 'Increment', NOW())", con);

            history.Parameters.AddWithValue("@sid", staffId);
            history.Parameters.AddWithValue("@amt", change);
            history.Parameters.AddWithValue("@old", oldSalary);
            history.Parameters.AddWithValue("@new", newSalary);
            history.ExecuteNonQuery();
        }

        LoadStaff(); // refresh grid
    }


    protected void DecreaseSalary(object sender, EventArgs e)
    {
        Button btn = (Button)sender;
        int staffId = Convert.ToInt32(btn.CommandArgument);

        using (MySqlConnection con = new MySqlConnection(cs))
        {
            con.Open();

            MySqlCommand get = new MySqlCommand(
                "SELECT MonthlySalary FROM staff WHERE StaffID=@id", con);
            get.Parameters.AddWithValue("@id", staffId);

            decimal oldSalary = Convert.ToDecimal(get.ExecuteScalar());

            decimal change = 1000;
            decimal newSalary = oldSalary - change;

            MySqlCommand update = new MySqlCommand(
                "UPDATE staff SET MonthlySalary=@new WHERE StaffID=@id", con);
            update.Parameters.AddWithValue("@new", newSalary);
            update.Parameters.AddWithValue("@id", staffId);
            update.ExecuteNonQuery();

            MySqlCommand history = new MySqlCommand(
            @"INSERT INTO staffsalaryhistory
          (StaffID, ChangeAmount, OldSalary, NewSalary, ChangeType, ChangeDate)
          VALUES (@sid, @amt, @old, @new, 'Decrement', NOW())", con);

            history.Parameters.AddWithValue("@sid", staffId);
            history.Parameters.AddWithValue("@amt", change);
            history.Parameters.AddWithValue("@old", oldSalary);
            history.Parameters.AddWithValue("@new", newSalary);
            history.ExecuteNonQuery();
        }

        LoadStaff();
    }



    void UpdateSalary(int id, int amount)
    {
        using (MySqlConnection con = new MySqlConnection(cs))
        {
            string q = "UPDATE Staff SET MonthlySalary = MonthlySalary + @amt WHERE StaffID=@id";
            MySqlCommand cmd = new MySqlCommand(q, con);
            cmd.Parameters.AddWithValue("@amt", amount);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        LoadStaff();
    }
}
