using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace webbanhang
{
    public partial class TrangChu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadNewProducts();
                LoadSaleProducts();
            }
        }
        void LoadNewProducts()
        {
            string query = "SELECT TOP 8 * FROM SanPham ORDER BY SanPhamID DESC";
            using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader rd = cmd.ExecuteReader();
                rptNewProducts.DataSource = rd;
                rptNewProducts.DataBind();
                rd.Close();
            }
        }
        void LoadSaleProducts()
        {
            string query = @"SELECT TOP 8 * FROM SanPham 
                         WHERE SalePrice IS NOT NULL AND SalePrice < Gia";
            using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["DB"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader rd = cmd.ExecuteReader();
                rptSaleProducts.DataSource = rd;
                rptSaleProducts.DataBind();
                rd.Close();
            }
        }
    }
}