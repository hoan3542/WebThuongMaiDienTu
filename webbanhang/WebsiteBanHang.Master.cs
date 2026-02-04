using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using webbanhang.Models;

namespace webbanhang
{
    public partial class WebsiteBanHang : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UpdateCartCount();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string query = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(query))
            {
                Response.Redirect("~/TimKiem.aspx?q=" + Server.UrlEncode(query));
            }
        }
        protected void Page_PreRender(object sender, EventArgs e)
        {
            UpdateCartCount();
        }

        private void UpdateCartCount()
        {
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang != null && gioHang.Count > 0)
            {
                int totalQuantity = gioHang.Sum(x => x.SoLuong);
                lblCartCount.Text = totalQuantity.ToString();
                lblCartCount.Visible = true;
            }
            else
            {
                lblCartCount.Text = "0";
            }
        }
    }
}