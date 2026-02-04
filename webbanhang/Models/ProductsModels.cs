using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace webbanhang.Models
{
    public class DanhMuc
    {
        public int DanhMucID { get; set; }
        public string TenDanhMuc { get; set; }
    }
    public class SanPham
    {
        public int SanPhamID { get; set; }
        public string TenSanPham { get; set; }
        public int DanhMucID { get; set; }
        public decimal Gia { get; set; } 
        public string HinhAnh { get; set; }  
        public string MieuTa { get; set; }    
        public int Kho { get; set; }          
        public decimal SalePrice { get; set; }
    }
    public class ProductsModels
    {
    }
}