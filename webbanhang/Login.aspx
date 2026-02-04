<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="webbanhang.Login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng nhập - Shop Badminton</title>

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css" />

    <style>
        body {
            background-color: #eef2f5;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .login-card {
            background: #ffffff;
            width: 100%;
            max-width: 420px;
            padding: 40px;
            border-radius: 15px; 
            box-shadow: 0 10px 30px rgba(0, 89, 255, 0.1); 
            text-align: center;
        }

        .login-title {
            font-weight: 800;
            color: #0d47a1; 
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .login-subtitle {
            color: #888;
            font-size: 14px;
            margin-bottom: 30px;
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

        .btn-login-custom {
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

            .btn-login-custom:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 20px rgba(13, 71, 161, 0.4);
                background: linear-gradient(45deg, #1976d2, #1565c0);
            }

        .login-links {
            margin-top: 25px;
            font-size: 14px;
        }

            .login-links a {
                color: #1565c0;
                font-weight: 600;
                text-decoration: none;
            }

                .login-links a:hover {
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

        <div class="login-card">
            <div class="mb-4">
                <img src="imgWeb/logoNoBackGround.png" alt="Logo" width="80" />
            </div>

            <h3 class="login-title">Đăng Nhập</h3>
            <p class="login-subtitle">Chào mừng bạn quay trở lại Shop Badminton</p>

            <div class="form-group mb-3 text-left">
                <label class="font-weight-bold small text-muted mb-1">Tên đăng nhập</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text border-0 bg-transparent pl-0">
                            <i class="fas fa-user text-primary"></i>
                        </span>
                    </div>
                    <asp:TextBox ID="txtUser" runat="server" CssClass="form-control form-control-custom" placeholder="Nhập username..."></asp:TextBox>
                </div>
            </div>

            <div class="form-group mb-4 text-left">
                <label class="font-weight-bold small text-muted mb-1">Mật khẩu</label>
                <div class="input-group">
                    <div class="input-group-prepend">
                        <span class="input-group-text border-0 bg-transparent pl-0">
                            <i class="fas fa-lock text-primary"></i>
                        </span>
                    </div>
                    <asp:TextBox ID="txtPass" runat="server" TextMode="Password" CssClass="form-control form-control-custom" placeholder="Nhập mật khẩu..."></asp:TextBox>
                </div>
            </div>

            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="d-block mb-3 small font-weight-bold"></asp:Label>

            <asp:Button ID="btnLogin" runat="server" Text="ĐĂNG NHẬP NGAY" CssClass="btn btn-block btn-login-custom w-100" OnClick="btnLogin_Click" />

            <div class="login-links">
                <p class="mb-2">
                    <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/TrangChu.aspx" CssClass="text-secondary">
                        <i class="fas fa-arrow-left"></i> Quay về trang chủ
                    </asp:HyperLink>
                </p>
                <div class="divider"></div>
                <p>
                    Chưa có tài khoản? 
                    <a href="Register.aspx">Đăng ký thành viên mới</a>
                </p>
            </div>
        </div>

    </form>
</body>
</html>
