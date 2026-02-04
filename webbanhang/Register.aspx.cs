using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
namespace webbanhang
{
    public partial class Register : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string username = txtUser.Text.Trim();
            string password = txtPass.Text;
            string email = txtEmail.Text.Trim();
            string defaultRole = "User";
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblMessage.Text = "Vui lòng nhập đầy đủ thông tin!";
                return;
            }

            string conStr = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                string checkSql = "SELECT COUNT(*) FROM [User] WHERE Username = @u OR Email = @e";
                SqlCommand checkCmd = new SqlCommand(checkSql, con);
                checkCmd.Parameters.AddWithValue("@u", username);
                checkCmd.Parameters.AddWithValue("@e", email);
                int count = (int)checkCmd.ExecuteScalar();
                if (count > 0)
                {
                    lblMessage.Text = "Tên đăng nhập hoặc Email đã tồn tại! Vui lòng chọn tên khác.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                string sql = "INSERT INTO [User] (Username, Password, Email, Role) VALUES (@u, @p, @e, @r)";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@u", username);
                cmd.Parameters.AddWithValue("@p", password);
                cmd.Parameters.AddWithValue("@e", email);
                cmd.Parameters.AddWithValue("@r", defaultRole);
                cmd.ExecuteNonQuery();
            }

            lblMessage.Text = "Đăng ký thành công! Mời bạn đăng nhập.";
            lblMessage.ForeColor = System.Drawing.Color.Green;
            txtUser.Text = "";
            txtEmail.Text = "";
        }
    }
}