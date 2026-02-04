using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using webbanhang.Models;

namespace webbanhang
{
    public partial class SanPham : System.Web.UI.Page
    {
        private DataAccess dal = new DataAccess();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTatCaSanPham();
            }
        }

        private void LoadTatCaSanPham()
        {
            List<webbanhang.Models.SanPham> sanPhams = dal.LayTatCaSanPham();
            lvSanPhams.DataSource = sanPhams;
            lvSanPhams.DataBind();
        }
    }
}