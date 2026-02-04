using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using webbanhang.Models;

namespace webbanhang
{
    public partial class ListSanPham : System.Web.UI.Page
    {
        private DataAccess dal = new DataAccess();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["catid"] != null)
                {
                    int catId;
                    if (int.TryParse(Request.QueryString["catid"], out catId))
                    {
                        LoadProducts(catId);
                    }
                }
                else
                {
                    lblCategoryName.Text = "TẤT CẢ SẢN PHẨM";
                }
            }
        }

        private void LoadProducts(int catId)
        {
            string tenDanhMuc = dal.GetCategoryName(catId);
            lblCategoryName.Text = string.IsNullOrEmpty(tenDanhMuc) ? "DANH MỤC KHÔNG TỒN TẠI" : tenDanhMuc;
            List<webbanhang.Models.SanPham> list = dal.GetProductByCategory(catId);

            if (list != null && list.Count > 0)
            {
                rptListProducts.DataSource = list;
                rptListProducts.DataBind();
                lblCount.Text = list.Count.ToString(); 

                pnlNoData.Visible = false;
            }
            else
            {
                pnlNoData.Visible = true;
                lblCount.Text = "0";
            }
        }
    }
}