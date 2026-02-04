<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="GioHang.aspx.cs" Inherits="webbanhang.GioHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container mt-5 mb-5">
        <h2 class="text-uppercase font-weight-bold mb-4">Giỏ hàng của bạn</h2>

        <asp:Panel ID="pnlEmptyCart" runat="server" Visible="false" CssClass="text-center py-5">
            <img src="https://img.icons8.com/ios/100/ea7b25/shopping-cart.png" class="mb-3" />
            <h4>Giỏ hàng đang trống!</h4>
            <p class="text-muted">Hãy thêm sản phẩm vào giỏ hàng nhé.</p>
            <a href="SanPham.aspx" class="btn btn-warning mt-3">Tiếp tục mua sắm</a>
        </asp:Panel>

        <asp:Panel ID="pnlCart" runat="server">
            <div class="row">
                <div class="col-lg-8">
                    <div class="card border-0 shadow-sm">
                        <div class="card-body p-0">
                            <table class="table table-borderless table-shopping-cart mb-0">
                                <thead class="text-muted bg-light">
                                    <tr class="small text-uppercase">
                                        <th scope="col" width="120">Sản phẩm</th>
                                        <th scope="col" width="300">Tên</th>
                                        <th scope="col" width="120">Số lượng</th>
                                        <th scope="col" width="120">Giá</th>
                                        <th scope="col" class="text-right" width="50">Xóa</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <asp:Repeater ID="rptGioHang" runat="server" OnItemCommand="rptGioHang_ItemCommand">
                                        <ItemTemplate>
                                            <tr class="border-bottom">
                                                <td>
                                                    <div class="img-wrap">
                                                        <img src='<%# "imgWeb/" + Eval("HinhAnh") %>' class="img-thumbnail img-sm" style="width: 80px; height: 80px; object-fit: cover;">
                                                    </div>
                                                </td>
                                                <td>
                                                    <a href='<%# "DetailSanPham.aspx?pid=" + Eval("SanPhamID") %>' class="text-dark font-weight-bold"><%# Eval("TenSanPham") %></a>
                                                    <br />
                                                    <small class="text-muted">Mã SP: <%# Eval("SanPhamID") %></small>
                                                </td>
                                                <td class="text-center" style="vertical-align: middle;">

                                                    <asp:TextBox ID="txtSoLuong" runat="server"
                                                        Text='<%# Eval("SoLuong") %>'
                                                        CssClass="form-control text-center mx-auto"
                                                        Style="width: 80px;"
                                                        AutoPostBack="true"
                                                        OnTextChanged="txtSoLuong_TextChanged"
                                                        ToolTip='<%# Eval("SanPhamID") %>'
                                                        TextMode="Number" min="1" />

                                                </td>
                                                <td>
                                                    <div class="price-wrap">
                                                        <span class="price text-danger font-weight-bold"><%# Eval("ThanhTien", "{0:N0}") %> đ</span>
                                                        <br>
                                                        <small class="text-muted"><%# Eval("Gia", "{0:N0}") %> đ / cái</small>
                                                    </div>
                                                </td>
                                                <td class="text-right">
                                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="Xoa" CommandArgument='<%# Eval("SanPhamID") %>' CssClass="btn btn-light btn-sm text-danger">
                                                        <i class="fa fa-trash"></i> ×
                                                    </asp:LinkButton>
                                                </td>
                                            </tr>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card shadow-sm border-0">
                        <div class="card-body">
                            <h5 class="card-title mb-4">Tổng đơn hàng</h5>

                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Tạm tính:</span>
                                <span class="font-weight-bold">
                                    <asp:Label ID="lblTamTinh" runat="server" Text="0 đ"></asp:Label></span>
                            </div>
                            <div class="d-flex justify-content-between mb-2">
                                <span class="text-muted">Phí vận chuyển:</span>
                                <span class="text-success">Miễn phí</span>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between mb-4">
                                <span class="font-weight-bold">Tổng cộng:</span>
                                <span class="font-weight-bold text-danger h5">
                                    <asp:Label ID="lblTongTien" runat="server" Text="0 đ"></asp:Label></span>
                            </div>
                            <a href="#" class="btn btn-warning btn-block btn-lg"
                                onclick="alert('Chức năng thanh toán đang được phát triển! Vui lòng quay lại sau.'); return false;">THANH TOÁN NGAY
                            </a><a href="SanPham.aspx" class="btn btn-light btn-block mt-2">Tiếp tục mua sắm</a>
                        </div>
                    </div>
                </div>
            </div>
        </asp:Panel>
    </div>

</asp:Content>
