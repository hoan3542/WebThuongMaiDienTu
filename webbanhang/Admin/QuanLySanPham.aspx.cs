using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using webbanhang.Models;

namespace webbanhang.Admin
{
    public partial class QuanLySanPham : System.Web.UI.Page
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
                LoadDanhSachSanPham();
                HienThiThongKe();
            }
        }
        private void LoadDanhSachSanPham()
        {
            gvSanPham.DataSource = dal.LayTatCaSanPham();
            gvSanPham.DataBind();
        }
        protected void gvSanPham_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {

            int id = Convert.ToInt32(gvSanPham.DataKeys[e.RowIndex].Value);

            dal.XoaSanPham(id);

            LoadDanhSachSanPham();
        }
        protected void gvSanPham_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int id = Convert.ToInt32(gvSanPham.DataKeys[e.NewEditIndex].Value);
            gvSanPham.EditIndex = -1;
            LoadDanhSachSanPham();
            Response.Redirect("EditSanPham.aspx?id=" + id);
        }
        private void HienThiThongKe()
        {
            if (Application["SoNguoiOnline"] != null)
            {
                lblOnlineAdmin.Text = Application["SoNguoiOnline"].ToString();
            }
            else
            {
                lblOnlineAdmin.Text = "1";
            }
            int luot = dal.LayLuotTruyCap();
            lblTongTruyCapAdmin.Text = string.Format("{0:N0}", luot);
        }
    }
}