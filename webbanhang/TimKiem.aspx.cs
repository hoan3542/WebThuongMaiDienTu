using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using webbanhang.Models;

namespace webbanhang
{
    public partial class TimKiem : System.Web.UI.Page
    {
        private DataAccess dal = new DataAccess();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string keyword = Request.QueryString["q"];

                if (!string.IsNullOrEmpty(keyword))
                {
                    keyword = Server.UrlDecode(keyword);
                    LoadSearchResults(keyword);
                }
                else
                {
                    lblResultsTitle.Text = "Vui lòng nhập từ khóa tìm kiếm.";
                    lblCount.Text = "0";
                    pnlNoResults.Visible = true;
                }
            }
        }
        private void LoadSearchResults(string keyword)
        {
            List<webbanhang.Models.SanPham> results = dal.TimKiemSanPham(keyword);
            lblResultsTitle.Text = $"Kết quả tìm kiếm cho: \"{keyword}\"";
            if (results != null && results.Count > 0)
            {
                rptSearchResults.DataSource = results;
                rptSearchResults.DataBind();
                lblCount.Text = results.Count.ToString();
                pnlNoResults.Visible = false;
            }
            else
            {
                lblCount.Text = "0";
                pnlNoResults.Visible = true;
            }
        }
    }
}