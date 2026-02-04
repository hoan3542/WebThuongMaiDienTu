<%@ Page Title="" Language="C#" MasterPageFile="~/WebsiteBanHang.Master" AutoEventWireup="true" CodeBehind="DetailSanPham.aspx.cs" Inherits="webbanhang.DetailSanPham" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <nav aria-label="breadcrumb" class="mt-3">
        <ol class="breadcrumb bg-transparent p-0">
            <li class="breadcrumb-item"><a href="TrangChu.aspx" class="text-dark">Trang chủ</a></li>
            <li class="breadcrumb-item"><a href="SanPham.aspx" class="text-dark">Sản phẩm</a></li>
            <li class="breadcrumb-item active">Chi tiết</li>
        </ol>
    </nav>

    <div class="product-detail-container bg-white p-4 rounded shadow-sm">
        <asp:FormView ID="fvChiTiet" runat="server" RenderOuterTable="false">
            <ItemTemplate>
                <div class="row">
                    <div class="col-md-5 mb-4">
                        <div class="main-image-box border rounded d-flex align-items-center justify-content-center">
                            <img src='<%# "imgWeb/" + Eval("HinhAnh") %>' alt='<%# Eval("TenSanPham") %>' class="img-fluid product-image-zoom" id="mainImg" />
                        </div>
                    </div>

                    <div class="col-md-7">
                        <h1 class="product-title"><%# Eval("TenSanPham") %></h1>

                        <div class="mb-3">
                            <span class="text-warning">★★★★★</span>
                            <span class="text-muted small">(20 đánh giá)</span>
                            <span class="text-success small ml-2"><i class="fa fa-check-circle"></i>Còn hàng</span>
                        </div>

                        <div class="price-section mb-4">
                            <span class="current-price"><%# Eval("SalePrice", "{0:N0} đ") %></span>
                            <span class="old-price ml-3"><%# Eval("Gia", "{0:N0} đ") %></span>
                        </div>

                        <div class="short-desc mb-4 text-secondary">
                            <p><%# Eval("MieuTa").ToString().Length > 150 ? Eval("MieuTa").ToString().Substring(0, 150) + "..." : Eval("MieuTa") %></p>
                        </div>

                        <div class="form-group d-flex align-items-center mb-4">
                            <label class="mr-3 font-weight-bold mb-0">Số lượng:</label>
                            <input type="number" value="1" min="1" max="10" class="form-control text-center" style="width: 70px; height: 40px;">
                        </div>

                        <div class="action-buttons mb-4">
                            <asp:Button ID="btnAddToCart" runat="server" Text="THÊM VÀO GIỎ"
                                CssClass="btn btn-outline-danger btn-lg mr-2"
                                OnClick="btnAddToCart_Click" />

                            <asp:Button ID="btnBuyNow" runat="server" Text="MUA NGAY"
                                CssClass="btn btn-danger btn-lg"
                                OnClick="btnAddToCart_Click" />
                        </div>

                        <div class="policy-box border rounded p-3 bg-light">
                            <div class="d-flex align-items-center mb-2">
                                <img src="https://img.icons8.com/ios/50/ea7b25/guarantee.png" width="24" class="mr-2" />
                                <span>Bảo hành chính hãng <strong>3 tháng</strong></span>
                            </div>
                            <div class="d-flex align-items-center mb-2">
                                <img src="https://img.icons8.com/ios/50/ea7b25/delivery--v1.png" width="24" class="mr-2" />
                                <span>Miễn phí vận chuyển đơn trên <strong>500k</strong></span>
                            </div>
                            <div class="d-flex align-items-center">
                                <img src="https://img.icons8.com/ios/50/ea7b25/return.png" width="24" class="mr-2" />
                                <span>Đổi trả trong vòng <strong>7 ngày</strong></span>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="row mt-5">
                    <div class="col-12">
                        <h4 class="border-bottom pb-2 mb-3">Mô tả sản phẩm</h4>
                        <div class="product-description text-justify">
                            <%# Eval("MieuTa") %>
                            <br />
                            <br />
                            <p>Sản phẩm chính hãng, chất lượng cao được phân phối bởi Shop Badminton. Phù hợp cho cả người mới chơi và vận động viên chuyên nghiệp.</p>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:FormView>
    </div>

</asp:Content>
