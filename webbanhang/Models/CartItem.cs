using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace webbanhang.Models
{
    public class CartItem
    {
        public int SanPhamID { get; set; }
        public string TenSanPham { get; set; }
        public string HinhAnh { get; set; }
        public decimal Gia { get; set; }
        public int SoLuong { get; set; }
        public int Kho { get; set; }

        public decimal ThanhTien
        {
            get { return SoLuong * Gia; }
        }
    }
}