<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="Sale.aspx.cs" Inherits="webbanhang.Sale" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h3 class="mb-3 mt-5 text-uppercase font-weight-bold" style="border-left: 5px solid #d9534f; padding-left: 10px;">Sale Off</h3>
        <div class="row" id="divSale">
            <asp:Repeater ID="rptSaleProducts" runat="server">
                <ItemTemplate>
                    <div class="col-6 col-md-3 mb-4 d-flex align-items-stretch">
                        <div class="card h-100 shadow-sm w-100" style="border: 1px solid #fbdddd;">
                            <div class="product-img-container">
                                <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>'>
                                    <img src='<%# "imgWeb/" + Eval("HinhAnh") %>' alt='<%# Eval("TenSanPham") %>' />
                                </a>
                                <div style="position: absolute; top: 10px; right: 10px; background: red; color: white; padding: 2px 8px; font-size: 12px; border-radius: 3px; font-weight: bold;">SALE</div>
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
                                    <div class="text-danger font-weight-bold" style="font-size: 18px;">
                                        <%# Eval("SalePrice","{0:N0}") %> đ
                               
                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>
