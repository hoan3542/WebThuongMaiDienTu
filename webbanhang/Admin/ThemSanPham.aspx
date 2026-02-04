<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="ThemSanPham.aspx.cs" Inherits="webbanhang.ThemSanPham" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="container mt-5 mb-5">
        <div class="card shadow-sm">
            <div class="card-header bg-primary text-white">
                <h4 class="mb-0 text-white">Thêm Sản Phẩm Mới</h4>
            </div>
            <div class="card-body">
                
                <div class="form-group">
                    <label>Tên sản phẩm:</label>
                    <asp:TextBox ID="txtTenSP" runat="server" CssClass="form-control" placeholder="Nhập tên sản phẩm"></asp:TextBox>
                </div>

                <div class="row">
                    <div class="col-md-6 form-group">
                        <label>Danh mục:</label>
                        <asp:DropDownList ID="ddlDanhMuc" runat="server" CssClass="form-control">
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-6 form-group">
                        <label>Số lượng trong kho:</label>
                        <asp:TextBox ID="txtKho" runat="server" CssClass="form-control" TextMode="Number" Text="10"></asp:TextBox>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 form-group">
                        <label>Giá gốc (VNĐ):</label>
                        <asp:TextBox ID="txtGia" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                    </div>

                    <div class="col-md-6 form-group">
                        <label>Giá Khuyến mãi (VNĐ):</label>
                        <asp:TextBox ID="txtGiaSale" runat="server" CssClass="form-control" TextMode="Number" Text="0"></asp:TextBox>
                    </div>
                </div>

                <div class="form-group">
                    <label>Hình ảnh:</label>
                    <div class="border p-2 rounded">
                        <asp:FileUpload ID="fileHinhAnh" runat="server" CssClass="form-control-file" />
                    </div>
                    <small class="text-muted">Chấp nhận file: .jpg, .png, .jpeg</small>
                </div>

                <div class="form-group">
                    <label>Mô tả chi tiết:</label>
                    <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5"></asp:TextBox>
                </div>

                <asp:Label ID="lblThongBao" runat="server" Text="" ForeColor="Red" Font-Bold="true"></asp:Label>
                <br /><br />

                <asp:Button ID="btnLuu" runat="server" Text="Lưu Sản Phẩm" CssClass="btn btn-success pl-4 pr-4" OnClick="btnLuu_Click" />
                <a href="QuanLySanPham.aspx" class="btn btn-secondary ml-2">Quay lại</a>

            </div>
        </div>
    </div>

</asp:Content>
