<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="SanPham.aspx.cs" Inherits="webbanhang.SanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <title>Tất cả Sản phẩm - Shop Badminton</title>
</asp:Content>
<%-- PHẦN CONTENT CHÍNH (BODY) --%>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container mt-4">
        <div class="row">

            <div class="col-md-3 mb-4">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-warning text-white font-weight-bold text-uppercase">
                        <i class="fa fa-list"></i>Danh mục
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item"><a href="#" class="text-dark">Vợt cầu lông</a></li>
                        <li class="list-group-item"><a href="#" class="text-dark">Giày cầu lông</a></li>
                        <li class="list-group-item"><a href="#" class="text-dark">Áo cầu lông</a></li>
                        <li class="list-group-item"><a href="#" class="text-dark">Váy cầu lông</a></li>
                        <li class="list-group-item"><a href="#" class="text-dark">Phụ kiện</a></li>
                    </ul>
                </div>

                <div class="card shadow-sm border-0 mt-4">
                    <div class="card-header bg-warning text-white font-weight-bold text-uppercase">
                        <i class="fa fa-filter"></i>Mức giá
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item"><a href="#" class="text-dark">Dưới 1 triệu</a></li>
                        <li class="list-group-item"><a href="#" class="text-dark">1 - 2 triệu</a></li>
                        <li class="list-group-item"><a href="#" class="text-dark">2 - 3 triệu</a></li>
                        <li class="list-group-item"><a href="#" class="text-dark">Trên 3 triệu</a></li>
                    </ul>
                </div>
            </div>

            <div class="col-md-9">

                <h2 class="mb-4 text-uppercase font-weight-bold" style="border-left: 5px solid #ea7b25; padding-left: 15px;">Tất Cả Sản Phẩm
                </h2>

                <div class="row">
                    <asp:Repeater ID="lvSanPhams" runat="server">
                        <ItemTemplate>
                            <div class="col-6 col-md-4 mb-4 d-flex align-items-stretch">

                                <div class="card h-100 shadow-sm border-0 w-100">

                                    <div class="product-img-container">
                                        <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>'>
                                            <img src='<%# "imgWeb/" + Eval("HinhAnh") %>' alt='<%# Eval("TenSanPham") %>' />
                                        </a>
                                    </div>

                                    <div class="card-body d-flex flex-column text-center p-3">

                                        <h6 class="product-title">
                                            <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>'>
                                                <%# Eval("TenSanPham") %>
                                            </a>
                                        </h6>

                                        <div class="price-box mt-auto">
                                            <p class="text-danger font-weight-bold mb-2" style="font-size: 16px;">
                                                <%# Eval("Gia", "{0:N0} VNĐ") %>
                                            </p>
                                            <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>' class="btn btn-outline-warning btn-sm btn-block">Xem chi tiết
                                            </a>
                                        </div>

                                    </div>
                                </div>

                            </div>
                        </ItemTemplate>

                        <FooterTemplate>
                            <asp:Label ID="lblEmpty" runat="server" Visible='<%# ((Repeater)Container.Parent).Items.Count == 0 %>' Text="Không tìm thấy sản phẩm nào." CssClass="alert alert-warning w-100 text-center" />
                        </FooterTemplate>

                    </asp:Repeater>
                </div>

            </div>
        </div>
    </div>

</asp:Content>
