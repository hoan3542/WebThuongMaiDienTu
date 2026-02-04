<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="ListSanPham.aspx.cs" Inherits="webbanhang.ListSanPham" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4 mb-5">
        
        <div class="border-bottom pb-2 mb-4 d-flex align-items-center justify-content-between">
            <h2 class="text-uppercase font-weight-bold text-dark m-0">
                <asp:Label ID="lblCategoryName" runat="server" Text="Danh sách sản phẩm"></asp:Label>
            </h2>
            <span class="text-muted">
                <asp:Label ID="lblCount" runat="server"></asp:Label> sản phẩm
            </span>
        </div>

        <div class="row">
            <asp:Repeater ID="rptListProducts" runat="server">
                <ItemTemplate>
                    <div class="col-6 col-md-3 mb-4 d-flex align-items-stretch">
                        <div class="card h-100 shadow-sm border-0 w-100">
                            
                            <div class="product-img-container">
                                <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>'>
                                    <img src='<%# "imgWeb/" + Eval("HinhAnh") %>' alt='<%# Eval("TenSanPham") %>' />
                                </a>
                            </div>

                            <div class="card-body text-center d-flex flex-column">
                                <h6 class="product-title">
                                    <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>'>
                                        <%# Eval("TenSanPham") %>
                                    </a>
                                </h6>

                                <div class="price-box">
                                     <div class="text-muted small text-decoration-line-through">
                                        <del><%# Eval("Gia","{0:N0}") %> đ</del>
                                    </div>
                                    <div class="text-danger font-weight-bold" style="font-size: 16px;">
                                        <%# Eval("SalePrice","{0:N0}") %> đ
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            
            <asp:Panel ID="pnlNoData" runat="server" Visible="false" CssClass="col-12 text-center py-5">
                <img src="https://img.icons8.com/ios/100/dddddd/nothing-found.png" class="mb-3"/>
                <h4 class="text-muted">Chưa có sản phẩm nào trong danh mục này.</h4>
                <a href="TrangChu.aspx" class="btn btn-warning mt-3">Quay lại trang chủ</a>
            </asp:Panel>
        </div>

    </div>
</asp:Content>
