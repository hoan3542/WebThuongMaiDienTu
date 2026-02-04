using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using webbanhang.Models;

namespace webbanhang.Models
{
    public class DataAccess
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["DB"].ConnectionString;

        //Ham: Tim Kiem
        public List<SanPham> TimKiemSanPham(string keyword)
        {
            List<SanPham> sanPhams = new List<SanPham>();

            string query = @"SELECT SanPhamID, TenSanPham, DanhMucID, Gia, HinhAnh, MieuTa, Kho, SalePrice 
                     FROM SanPham 
                     WHERE TenSanPham LIKE @key OR MieuTa LIKE @key";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@key", "%" + keyword + "%");
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    while (reader.Read())
                    {
                        sanPhams.Add(new SanPham
                        {
                            SanPhamID = reader.GetInt32(0),
                            TenSanPham = reader.GetString(1),
                            DanhMucID = reader.GetInt32(2),
                            Gia = reader.GetDecimal(3),
                            HinhAnh = reader.GetString(4),
                            MieuTa = reader.GetString(5),
                            Kho = reader.GetInt32(6),
                            SalePrice = reader.GetDecimal(7)
                        });
                    }
                }
            }
            return sanPhams;
        }
        // Hàm: Lấy tất cả Danh mục sản phẩm
        public List<DanhMuc> LayTatCaDanhMuc()
        {
            List<DanhMuc> danhMucs = new List<DanhMuc>();
            string query = "SELECT DanhMucID, TenSanPham FROM DanhMucSanPham";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        danhMucs.Add(new DanhMuc
                        {
                            DanhMucID = reader.GetInt32(0),
                            TenDanhMuc = reader.GetString(1)
                        });
                    }
                }
            }
            return danhMucs;
        }

        //Lấy Sản phẩm theo Danh mục (Chỉ lấy 10 sản phẩm đầu tiên cho menu)
        public List<SanPham> LaySanPhamTheoDanhMuc(int danhMucId)
        {
            List<SanPham> sanPhams = new List<SanPham>();
            // Sử dụng TOP 10 (hoặc tương đương) để giới hạn dữ liệu hiển thị trên menu
            string query = "SELECT TOP 10 SanPhamID, TenSanPham FROM SanPham WHERE DanhMucID = @DanhMucID";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DanhMucID", danhMucId);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        sanPhams.Add(new SanPham
                        {
                            SanPhamID = reader.GetInt32(0),
                            TenSanPham = reader.GetString(1)
                        });
                    }
                }
            }
            return sanPhams;
        }
        public List<SanPham> LayTatCaSanPham()
        {
            List<SanPham> sanPhams = new List<SanPham>();
            string query = "SELECT SanPhamID, TenSanPham, DanhMucID, Gia, HinhAnh, MieuTa, Kho, SalePrice FROM SanPham";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        sanPhams.Add(new SanPham
                        {
                            SanPhamID = reader.GetInt32(0),
                            TenSanPham = reader.GetString(1),
                            DanhMucID = reader.GetInt32(2),
                            Gia = reader.GetDecimal(3),
                            HinhAnh = reader.GetString(4),
                            MieuTa = reader.GetString(5),
                            Kho = reader.GetInt32(6),
                            SalePrice = reader.GetDecimal(7)
                        });
                    }
                }
            }
            return sanPhams;
        }
        public SanPham LayChiTietSanPham(int sanPhamId)
        {
            SanPham sanPham = null;

            // Truy vấn lấy đầy đủ thông tin
            string query = "SELECT SanPhamID, TenSanPham, DanhMucID, Gia, HinhAnh, MieuTa, Kho, SalePrice FROM SanPham WHERE SanPhamID = @SanPhamID";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@SanPhamID", sanPhamId);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        sanPham = new SanPham
                        {
                            SanPhamID = reader.GetInt32(0),
                            TenSanPham = reader.GetString(1),
                            Gia = reader.GetDecimal(3),
                            HinhAnh = reader.GetString(4),
                            MieuTa = reader.GetString(5),
                            // Kho = reader.GetInt32(6),
                            SalePrice = reader.GetDecimal(7)
                        };
                    }
                }
            }
            return sanPham;
        }
        public List<SanPham> GetProductByCategory(int danhMucId)
        {
            List<SanPham> list = new List<SanPham>();
            string query = "SELECT SanPhamID, TenSanPham, DanhMucID, Gia, HinhAnh, MieuTa, Kho, SalePrice FROM SanPham WHERE DanhMucID = @DanhMucID";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DanhMucID", danhMucId);
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        list.Add(new SanPham
                        {
                            SanPhamID = reader.GetInt32(0),
                            TenSanPham = reader.GetString(1),
                            DanhMucID = reader.GetInt32(2),
                            Gia = reader.GetDecimal(3),
                            HinhAnh = reader.GetString(4),
                            MieuTa = reader.GetString(5),
                            Kho = reader.GetInt32(6),
                            SalePrice = reader.GetDecimal(7)
                        });
                    }
                }
            }
            return list;
        }

        // 2. Hàm lấy Tên Danh Mục (để hiện lên tiêu đề trang)
        public string GetCategoryName(int danhMucId)
        {
            string tenDanhMuc = "";
            // Lưu ý: Cột tên trong DB của bạn là TenSanPham (theo ảnh cũ bạn gửi)
            string query = "SELECT TenSanPham FROM DanhMucSanPham WHERE DanhMucID = @DanhMucID";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@DanhMucID", danhMucId);
                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                    {
                        tenDanhMuc = result.ToString();
                    }
                }
            }
            return tenDanhMuc;
        }
        public void XoaSanPham(int sanPhamId)
        {
            string query = "DELETE FROM SanPham WHERE SanPhamID = @id";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@id", sanPhamId);
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
        public void ThemSanPham(string ten, int danhMucID, decimal gia, decimal giaSale, int kho, string hinhAnh, string mieuTa)
        {
            string query = @"INSERT INTO SanPham (TenSanPham, DanhMucID, Gia, SalePrice, Kho, HinhAnh, MieuTa) 
                     VALUES (@ten, @dmid, @gia, @sale, @kho, @hinh, @mota)";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ten", ten);
                    cmd.Parameters.AddWithValue("@dmid", danhMucID);
                    cmd.Parameters.AddWithValue("@gia", gia);
                    cmd.Parameters.AddWithValue("@sale", giaSale);
                    cmd.Parameters.AddWithValue("@kho", kho);
                    cmd.Parameters.AddWithValue("@hinh", hinhAnh);
                    cmd.Parameters.AddWithValue("@mota", mieuTa);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
        public void CapNhatSanPham(int id, string ten, int danhMucID, decimal gia, decimal giaSale, int kho, string hinhAnh, string mieuTa)
        {
            string query = @"UPDATE SanPham 
                     SET TenSanPham=@ten, DanhMucID=@dmid, Gia=@gia, SalePrice=@sale, Kho=@kho, HinhAnh=@hinh, MieuTa=@mota 
                     WHERE SanPhamID=@id";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.Parameters.AddWithValue("@ten", ten);
                    cmd.Parameters.AddWithValue("@dmid", danhMucID);
                    cmd.Parameters.AddWithValue("@gia", gia);
                    cmd.Parameters.AddWithValue("@sale", giaSale);
                    cmd.Parameters.AddWithValue("@kho", kho);
                    cmd.Parameters.AddWithValue("@hinh", hinhAnh);
                    cmd.Parameters.AddWithValue("@mota", mieuTa);

                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
        public DataTable LayBangSanPhamAdmin()
        {
            DataTable dt = new DataTable();
            string query = @"SELECT sp.SanPhamID, sp.TenSanPham, sp.HinhAnh, sp.Gia, sp.Kho, dm.TenSanPham AS TenDanhMuc 
                     FROM SanPham sp 
                     LEFT JOIN DanhMucSanPham dm ON sp.DanhMucID = dm.DanhMucID
                     ORDER BY sp.SanPhamID DESC";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(dt);
                }
            }
            return dt;
        }
        public void TangLuotTruyCap()
        {
            string query = "UPDATE ThongKeTruyCap SET LuotTruyCap = LuotTruyCap + 1";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                }
            }
        }
        public int LayLuotTruyCap()
        {
            string query = "SELECT TOP 1 LuotTruyCap FROM ThongKeTruyCap";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null)
                    {
                        return Convert.ToInt32(result);
                    }
                }
            }
            return 0;
        }
    }
}