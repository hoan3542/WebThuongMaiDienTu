<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="webbanhang.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng ký thành viên - Shop Badminton</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />

    <style>
        body {
            background-color: #eef2f5; 
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding: 30px 0; 
        }

        .register-card {
            background: #ffffff;
            width: 100%;
            max-width: 450px; 
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 89, 255, 0.1);
            text-align: center;
        }

        .register-title {
            font-weight: 800;
            color: #0d47a1; 
            margin-bottom: 5px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .register-subtitle {
            color: #888;
            font-size: 14px;
            margin-bottom: 25px;
        }

        .form-control-custom {
            height: 50px;
            border-radius: 8px;
            background: #f8f9fa;
            border: 1px solid #e1e5eb;
            padding-left: 20px;
            font-size: 15px;
            transition: all 0.3s;
        }

            .form-control-custom:focus {
                background: #fff;
                border-color: #0d47a1;
                box-shadow: 0 0 0 4px rgba(13, 71, 161, 0.1);
            }

        .input-group-text {
            border: none;
            background: transparent;
            color: #0d47a1;
        }

        .btn-register-custom {
            background: linear-gradient(45deg, #1565c0, #0d47a1);
            border: none;
            color: white;
            height: 50px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 16px;
            letter-spacing: 1px;
            box-shadow: 0 5px 15px rgba(13, 71, 161, 0.3);
            transition: all 0.3s;
        }

            .btn-register-custom:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(13, 71, 161, 0.4);
                background: linear-gradient(45deg, #1976d2, #1565c0);
                color: #fff;
            }

        /* Link liên kết */
        .register-links {
            margin-top: 25px;
            font-size: 14px;
        }

            .register-links a {
                color: #1565c0;
                font-weight: 600;
                text-decoration: none;
            }

                .register-links a:hover {
                    text-decoration: underline;
                }

        .divider {
            height: 1px;
            background: #eee;
            margin: 20px 0;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <div class="register-card">
            <div class="mb-3">
                <img src="imgWeb/logoNoBackGround.png" alt="Logo" width="70" />
            </div>

            <h3 class="register-title">Đăng Ký</h3>
            <p class="register-subtitle">Tạo tài khoản để nhận ưu đãi từ Shop Badminton</p>

            <div class="form-group mb-3 text-left">
                <label class="font-weight-bold small text-muted mb-1">Tên đăng nhập</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text"><i class="fas fa-user"></i></span>
                    </div>
                    <asp:TextBox ID="txtUser" runat="server" CssClass="form-control form-control-custom" placeholder="Chọn tên đăng nhập..."></asp:TextBox>
                </div>
            </div>

            <div class="form-group mb-3 text-left">
                <label class="font-weight-bold small text-muted mb-1">Địa chỉ Email</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                    </div>
                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control form-control-custom" placeholder="Nhập email của bạn..."></asp:TextBox>
                </div>
            </div>

            <div class="form-group mb-4 text-left">
                <label class="font-weight-bold small text-muted mb-1">Mật khẩu</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text"><i class="fas fa-lock"></i></span>
                    </div>
                    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" CssClass="form-control form-control-custom" placeholder="Tạo mật khẩu..."></asp:TextBox>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="d-block mb-3 small font-weight-bold"></asp:Label>

            <asp:Button ID="btnRegister" runat="server" Text="ĐĂNG KÝ THÀNH VIÊN" CssClass="btn btn-block btn-register-custom w-100" OnClick="btnRegister_Click" />

            <div class="register-links">
                <p class="mb-2">
                    Đã có tài khoản? 
                    <a href="Login.aspx">Đăng nhập ngay</a>
                </p>
                <div class="divider"></div>
                <p>
                    <a href="TrangChu.aspx" class="text-secondary">
                        <i class="fas fa-arrow-left"></i>Quay về trang chủ
                    </a>
                </p>
            </div>
        </div>

    </form>
</body>
</html>
