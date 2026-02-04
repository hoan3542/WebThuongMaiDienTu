<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="EditSanPham.aspx.cs" Inherits="webbanhang.EditSanPham" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5 mb-5">
        <div class="card shadow-sm">
            <div class="card-header bg-warning text-white">
                <h4 class="mb-0 font-weight-bold">Chỉnh Sửa Sản Phẩm</h4>
            </div>
            <div class="card-body">
                
                <div class="form-group">
                    <label>Mã sản phẩm (ID):</label>
                    <asp:TextBox ID="txtID" runat="server" CssClass="form-control" Enabled="false"></asp:TextBox>
                </div>

                <div class="form-group">
                    <label>Tên sản phẩm:</label>
                    <asp:TextBox ID="txtTenSP" runat="server" CssClass="form-control"></asp:TextBox>
                </div>

                <div class="row">
                    <div class="col-md-6 form-group">
                        <label>Danh mục:</label>
                        <asp:DropDownList ID="ddlDanhMuc" runat="server" CssClass="form-control"></asp:DropDownList>
                    </div>
                    <div class="col-md-6 form-group">
                        <label>Số lượng kho:</label>
                        <asp:TextBox ID="txtKho" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 form-group">
                        <label>Giá gốc (VNĐ):</label>
                        <asp:TextBox ID="txtGia" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                    </div>
                    <div class="col-md-6 form-group">
                        <label>Giá Sale (VNĐ):</label>
                        <asp:TextBox ID="txtGiaSale" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                    </div>
                </div>

                <div class="form-group">
                    <label>Hình ảnh hiện tại:</label><br />
                    <asp:Image ID="imgHinhAnh" runat="server" Width="150px" CssClass="img-thumbnail mb-2" />
                    
                    <asp:HiddenField ID="hdfHinhAnhCu" runat="server" />
                    
                    <div class="custom-file border rounded mt-2">
                        <asp:FileUpload ID="fileHinhAnh" runat="server" CssClass="custom-file-input" />
                    </div>
                    <small class="text-muted">Nếu không chọn ảnh mới, hệ thống sẽ giữ nguyên ảnh cũ.</small>
                </div>

                <div class="form-group">
                    <label>Mô tả chi tiết:</label>
                    <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="5"></asp:TextBox>
                </div>

                <asp:Label ID="lblThongBao" runat="server" Text="" ForeColor="Red" Font-Bold="true"></asp:Label>
                <br /><br />

                <asp:Button ID="btnCapNhat" runat="server" Text="Lưu Thay Đổi" CssClass="btn btn-warning text-white pl-4 pr-4" OnClick="btnCapNhat_Click" />
                <a href="QuanLySanPham.aspx" class="btn btn-secondary ml-2">Hủy bỏ</a>

            </div>
        </div>
    </div>
</asp:Content>
