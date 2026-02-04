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
    public partial class GioHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadGioHang();
            }
        }

        private void LoadGioHang()
        {
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;

            if (gioHang == null || gioHang.Count == 0)
            {
                pnlEmptyCart.Visible = true;
                pnlCart.Visible = false;
            }
            else
            {
                pnlEmptyCart.Visible = false;
                pnlCart.Visible = true;
                rptGioHang.DataSource = gioHang;
                rptGioHang.DataBind();
                decimal tongTien = gioHang.Sum(x => x.ThanhTien);
                lblTamTinh.Text = string.Format("{0:N0} đ", tongTien);
                lblTongTien.Text = string.Format("{0:N0} đ", tongTien);
            }
        }
        protected void rptGioHang_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Xoa")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
                CartItem itemXoa = gioHang.FirstOrDefault(x => x.SanPhamID == id);
                if (itemXoa != null)
                {
                    gioHang.Remove(itemXoa);
                    Session["GioHang"] = gioHang;
                    LoadGioHang(); 
                }
            }
        }
        protected void txtSoLuong_TextChanged(object sender, EventArgs e)
        {
            TextBox txtQty = (TextBox)sender;
            int sanPhamId = Convert.ToInt32(txtQty.ToolTip);
            int newQuantity;
            List<CartItem> gioHang = Session["GioHang"] as List<CartItem>;
            if (gioHang == null) return;
            CartItem item = gioHang.FirstOrDefault(x => x.SanPhamID == sanPhamId);
            if (item != null && int.TryParse(txtQty.Text, out newQuantity))
            {
                if (newQuantity <= 0)
                {
                    item.SoLuong = 1;
                }
                else if (newQuantity > item.Kho)
                {
                    item.SoLuong = item.Kho;
                    string script = $"alert('Trong kho chỉ còn {item.Kho} sản phẩm!');";
                    ClientScript.RegisterStartupScript(this.GetType(), "AlertKho", script, true);
                }
                else
                {
                    item.SoLuong = newQuantity;
                }

                Session["GioHang"] = gioHang;
            }
            LoadGioHang();
        }
    }
}