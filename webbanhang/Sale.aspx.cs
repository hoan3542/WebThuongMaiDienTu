using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using webbanhang.Models;
using System.Configuration;

namespace webbanhang
{
    public partial class Sale : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSaleProducts();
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