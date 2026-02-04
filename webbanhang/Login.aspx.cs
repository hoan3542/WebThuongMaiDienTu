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
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUser.Text;
            string password = txtPass.Text;

            string conStr = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();
                string sql = "SELECT Role FROM [User] WHERE Username = @u AND Password = @p";
                SqlCommand cmd = new SqlCommand(sql, con);
                cmd.Parameters.AddWithValue("@u", username);
                cmd.Parameters.AddWithValue("@p", password);
                object result = cmd.ExecuteScalar();

                if (result != null) 
                {
                    string role = result.ToString();

                    Session["Username"] = username;
                    Session["Role"] = role; 

                    if (role == "Admin")
                    {
                        Response.Redirect("~/Admin/QuanLySanPham.aspx");
                    }
                    else
                    {
                        Response.Redirect("TrangChu.aspx");
                    }
                }
                else
                {
                    lblMessage.Text = "Sai tên đăng nhập hoặc mật khẩu!";
                }
            }
        }
    }
}