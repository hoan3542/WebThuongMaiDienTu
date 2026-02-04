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
    public partial class DetailSanPham : System.Web.UI.Page
    {
        private DataAccess dal = new DataAccess();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["pid"] != null)
                {
                    int productId;
                    if (int.TryParse(Request.QueryString["pid"], out productId))
                    {
                        LoadChiTiet(productId);
                    }
                }
                else
                {
                    Response.Redirect("TrangChu.aspx");
                }
            }
        }

        private void LoadChiTiet(int id)
        {
            webbanhang.Models.SanPham sp = dal.LayChiTietSanPham(id);

            if (sp != null)
            {
                fvChiTiet.DataSource = new List<webbanhang.Models.SanPham> { sp };
                fvChiTiet.DataBind();
            }
        }
        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                string script = "<script>alert('Bạn cần đăng nhập để mua hàng!'); window.location='Login.aspx';</script>";
                ClientScript.RegisterStartupScript(this.GetType(), "LoginAlert", script);
                return; 
            }
            if (Request.QueryString["pid"] == null) return;
            int id = Convert.ToInt32(Request.QueryString["pid"]);
            
            var sp = dal.LayChiTietSanPham(id);
            if (sp == null) return;
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null)
            {
                gioHang = new List<CartItem>();
            }

            CartItem item = gioHang.FirstOrDefault(x => x.SanPhamID == id);

            if (item != null)
            {
                item.SoLuong++;
            }
            else
            {
                gioHang.Add(new CartItem
                {
                    SanPhamID = sp.SanPhamID,
                    TenSanPham = sp.TenSanPham,
                    HinhAnh = sp.HinhAnh,
                    Gia = sp.SalePrice > 0 ? (decimal)sp.SalePrice : sp.Gia,
                    SoLuong = 1,
                    Kho = sp.Kho
                });
            }
            Session["GioHang"] = gioHang;
            Response.Redirect("GioHang.aspx");
        }
    }
}