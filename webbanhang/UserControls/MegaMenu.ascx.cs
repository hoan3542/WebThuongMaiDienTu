using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using webbanhang.Models;

namespace webbanhang.UserControls
{
    public partial class MegaMenu : System.Web.UI.UserControl
    {
        private DataAccess dal = new DataAccess();
        public List<DanhMuc> DanhMucMenu { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                DanhMucMenu = dal.LayTatCaDanhMuc();
                rptDanhMuc.DataBind();
            }
        }
        public List<webbanhang.Models.SanPham> GetSanPhamsForDisplay(object danhMucIDObj)
        {
            if (danhMucIDObj != null && danhMucIDObj != DBNull.Value)
            {
                int danhMucId = Convert.ToInt32(danhMucIDObj);
                return dal.LaySanPhamTheoDanhMuc(danhMucId);
            }
            return new List<webbanhang.Models.SanPham>();
        }
    }
}