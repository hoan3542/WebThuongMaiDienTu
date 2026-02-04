<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="MegaMenu.ascx.cs" Inherits="webbanhang.UserControls.MegaMenu" %>
<div class="dropdown-menu mega-menu border-0 shadow-lg" aria-labelledby="navbarDropdown">
    <div class="container">
        <div class="row">

            <asp:Repeater ID="rptDanhMuc" runat="server" DataSource='<%# DanhMucMenu %>'>
                <ItemTemplate>
                    <%-- Dùng class col-md-2_4 đã tạo trong CSS để chia 5 cột --%>
                    <div class="col-md-2_4 pr-4">
                        <%-- Tiêu đề Danh mục chính --%>
                        <h5 class="mega-menu-title">
                            <a href='<%# "ListSanPham.aspx?catid=" + Eval("DanhMucID") %>'>
                                <%# Eval("TenDanhMuc") %>
                            </a>
                        </h5>

                        <%-- Danh sách Sản phẩm con --%>
                        <ul class="list-unstyled">
                            <%-- Lặp qua các sản phẩm con --%>
                            <asp:Repeater runat="server" DataSource='<%# GetSanPhamsForDisplay(Eval("DanhMucID")) %>'>
                                <ItemTemplate>
                                    <li>
                                        <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>'>
                                            <%# Eval("TenSanPham") %>
                                        </a>
                                    </li>
                                </ItemTemplate>
                            </asp:Repeater>

                            <%-- Link xem thêm cố định --%>
                            <li>
                                <a href='<%# "ListSanPham.aspx?catid=" + Eval("DanhMucID") %>' class="view-more">Xem thêm</a>
                            </li>
                        </ul>
                    </div>
                </ItemTemplate>
            </asp:Repeater>            
        </div>
    </div>
</div>
