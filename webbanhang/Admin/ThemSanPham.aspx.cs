using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using webbanhang.Models; 
using System.IO;

namespace webbanhang
{
    public partial class ThemSanPham : System.Web.UI.Page
    {
        private DataAccess dal = new DataAccess();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                Response.Redirect("~/Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadDanhMuc();
            }
        }
        private void LoadDanhMuc()
        {
            ddlDanhMuc.DataSource = dal.LayTatCaDanhMuc();
            ddlDanhMuc.DataTextField = "TenDanhMuc"; 
            ddlDanhMuc.DataValueField = "DanhMucID";
            ddlDanhMuc.DataBind();
        }
        protected void btnLuu_Click(object sender, EventArgs e)
        {
            try
            {
                string tenSP = txtTenSP.Text;
                int maDM = int.Parse(ddlDanhMuc.SelectedValue);
                decimal gia = decimal.Parse(txtGia.Text);
                decimal giaSale = string.IsNullOrEmpty(txtGiaSale.Text) ? 0 : decimal.Parse(txtGiaSale.Text);

                int kho = int.Parse(txtKho.Text);
                string moTa = txtMoTa.Text;
                string tenFileAnh = "no-image.jpg";

                if (fileHinhAnh.HasFile)
                {
                    tenFileAnh = fileHinhAnh.FileName;
                    string path = Server.MapPath("~/imgWeb/" + tenFileAnh);
                    fileHinhAnh.SaveAs(path);
                }
                dal.ThemSanPham(tenSP, maDM, gia, giaSale, kho, tenFileAnh, moTa);
                lblThongBao.Text = "Thêm sản phẩm thành công!";
                lblThongBao.ForeColor = System.Drawing.Color.Green;
                txtTenSP.Text = "";
                txtGia.Text = "";
                txtMoTa.Text = "";
            }
            catch (Exception ex)
            {
                lblThongBao.Text = "Lỗi: " + ex.Message;
                lblThongBao.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}