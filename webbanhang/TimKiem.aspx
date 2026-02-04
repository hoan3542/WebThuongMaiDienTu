<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="TimKiem.aspx.cs" Inherits="webbanhang.TimKiem" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-4 mb-5">

        <div class="border-bottom pb-2 mb-4">
            <h2 class="text-uppercase font-weight-bold text-dark m-0" style="border-left: 5px solid #ffb300; padding-left: 15px;">
                <asp:label id="lblResultsTitle" runat="server" text="Đang tìm kiếm..."></asp:label>
            </h2>
            <span class="text-muted">Tìm thấy:
                <asp:label id="lblCount" runat="server"></asp:label>
                sản phẩm
            </span>
        </div>

        <asp:panel id="pnlNoResults" runat="server" visible="false" cssclass="text-center py-5">
            <img src="https://img.icons8.com/ios/100/dddddd/nothing-found.png" alt="Không tìm thấy" class="mb-3"/>
            <h4 class="text-muted">Rất tiếc, không tìm thấy sản phẩm nào phù hợp.</h4>
            <a href="SanPham.aspx" class="btn btn-warning mt-3">Xem tất cả sản phẩm</a>
        </asp:panel>

        <div class="row">
            <asp:repeater id="rptSearchResults" runat="server">
                <ItemTemplate>
                    <div class="col-6 col-md-3 mb-4 d-flex align-items-stretch">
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
                                    <div class="text-danger font-weight-bold" style="font-size: 16px;">
                                        <%# Eval("SalePrice", "{0:N0}") %> đ
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:repeater>
        </div>

    </div>
</asp:Content>
