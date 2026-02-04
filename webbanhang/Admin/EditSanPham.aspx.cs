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
    public partial class EditSanPham : System.Web.UI.Page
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
                if (Request.QueryString["id"] != null)
                {
                    int id = int.Parse(Request.QueryString["id"]);
                    LoadData(id); 
                }
            }
        }
        private void LoadDanhMuc()
        {
            ddlDanhMuc.DataSource = dal.LayTatCaDanhMuc();
            ddlDanhMuc.DataTextField = "TenDanhMuc";
            ddlDanhMuc.DataValueField = "DanhMucID";
            ddlDanhMuc.DataBind();
        }
        private void LoadData(int id)
        {
            var sp = dal.LayChiTietSanPham(id);
            if (sp != null)
            {
                txtID.Text = sp.SanPhamID.ToString();
                txtTenSP.Text = sp.TenSanPham;
                ddlDanhMuc.SelectedValue = sp.DanhMucID.ToString();
                
                txtKho.Text = sp.Kho.ToString();
                txtGia.Text = sp.Gia.ToString("0");
                txtGiaSale.Text = sp.SalePrice.ToString("0");
                txtMoTa.Text = sp.MieuTa;
                imgHinhAnh.ImageUrl = "~/imgWeb/" + sp.HinhAnh;
                hdfHinhAnhCu.Value = sp.HinhAnh;
            }
        }

        protected void btnCapNhat_Click(object sender, EventArgs e)
        {
            try
            {
                int id = int.Parse(txtID.Text);
                string tenSP = txtTenSP.Text;
                int maDM = int.Parse(ddlDanhMuc.SelectedValue);
                decimal gia = decimal.Parse(txtGia.Text);
                decimal giaSale = string.IsNullOrEmpty(txtGiaSale.Text) ? 0 : decimal.Parse(txtGiaSale.Text);
                int kho = int.Parse(txtKho.Text);
                string moTa = txtMoTa.Text;
                
                string tenFileAnh = "";
                if (fileHinhAnh.HasFile) 
                {
                    tenFileAnh = fileHinhAnh.FileName;
                    string path = Server.MapPath("~/imgWeb/" + tenFileAnh);
                    fileHinhAnh.SaveAs(path);
                }
                else 
                {
                    tenFileAnh = hdfHinhAnhCu.Value;
                }
                dal.CapNhatSanPham(id, tenSP, maDM, gia, giaSale, kho, tenFileAnh, moTa);
                Response.Write("<script>alert('Cập nhật thành công!'); window.location='QuanLySanPham.aspx';</script>");
            }
            catch (Exception ex)
            {
                lblThongBao.Text = "Lỗi: " + ex.Message;
            }
        }
    }
}