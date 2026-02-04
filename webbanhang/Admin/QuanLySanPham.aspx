<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="QuanLySanPham.aspx.cs" Inherits="webbanhang.Admin.QuanLySanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-5">
        <h2 class="text-primary">Trang Quản Trị Sản Phẩm</h2>
        <p>Xin chào Admin: <b><%= Session["Username"] %></b></p>

        <a href='<%= ResolveUrl("~/Admin/ThemSanPham.aspx") %>' class="btn btn-success mb-3">
            <i class="fa fa-plus"></i>Thêm sản phẩm mới
</a>

        <asp:GridView ID="gvSanPham" runat="server" CssClass="table table-bordered table-hover"
            AutoGenerateColumns="False" DataKeyNames="SanPhamID"
            OnRowDeleting="gvSanPham_RowDeleting" OnRowEditing="gvSanPham_RowEditing">

            <Columns>
                <asp:BoundField DataField="SanPhamID" HeaderText="ID" ReadOnly="True" />

                <asp:TemplateField HeaderText="Hình ảnh">
                    <ItemTemplate>
                        <img src='<%# "../imgWeb/" + Eval("HinhAnh") %>' width="50" />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="TenSanPham" HeaderText="Tên Sản Phẩm" />
                <asp:BoundField DataField="Gia" HeaderText="Giá" DataFormatString="{0:N0}" />
                <asp:BoundField DataField="Kho" HeaderText="Kho" />

                <asp:CommandField ShowEditButton="True" HeaderText="Sửa" ControlStyle-CssClass="btn btn-sm btn-primary" />
                <asp:CommandField ShowDeleteButton="True" HeaderText="Xóa" ControlStyle-CssClass="btn btn-sm btn-danger" />
            </Columns>

        </asp:GridView>
        <div class="mt-4 p-3 bg-light rounded text-center border">
            <h5 class="text-secondary mb-2">Thống Kê Hệ Thống</h5>
            <span class="mr-4" style="font-size: 16px;">
                <i class="fa fa-users text-primary"></i>Đang Online: 
               
                <asp:Label ID="lblOnlineAdmin" runat="server" Font-Bold="true" Text="0" ForeColor="Red"></asp:Label>
            </span>
            <span style="font-size: 16px;">
                <i class="fa fa-eye text-success"></i>Tổng truy cập: 
               
                <asp:Label ID="lblTongTruyCapAdmin" runat="server" Font-Bold="true" Text="0" ForeColor="Blue"></asp:Label>
            </span>
        </div>
    </div>

</asp:Content>
