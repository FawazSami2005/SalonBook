<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="SalonBook.Home" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>الرئيسية — SalonBook</title>

    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Tahoma, Arial;
            background: #F5EDE0;
            color: #2a1f10;
            direction: rtl;
            min-height: 100vh;
        }
        .navbar {
            background: #3E2A1A;
            padding: 0 24px;
            height: 60px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
        }
        .logo {
            color: #D4A85F;
            font-size: 20px;
            letter-spacing: 2px;
            font-weight: 700;
            text-decoration: none;
        }
        .nav-links a {
            color: #E8D9C0;
            text-decoration: none;
            margin: 0 12px;
            font-size: 14px;
        }
        .nav-links a:hover { color: #D4A85F; }
        .user-info { color: #E8D9C0; font-size: 13px; }
        .logout-link {
            color: #D4A85F !important;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 13px;
            text-decoration: none;
        }
        .hero {
            background: linear-gradient(135deg, #5C3D24, #3E2A1A);
            padding: 60px 24px;
            text-align: center;
            color: #fff;
        }
        .hero-kicker {
            color: #D4A85F;
            font-size: 11px;
            letter-spacing: 3px;
            margin-bottom: 14px;
            font-weight: 600;
        }
        .hero h1 {
            font-size: 32px;
            font-weight: 600;
            margin-bottom: 14px;
            line-height: 1.4;
        }
        .hero h1 .gold { color: #D4A85F; }
        .hero p { color: #D4C4A8; font-size: 14px; }

        .section {
            padding: 40px 24px;
            max-width: 1100px;
            margin: 0 auto;
        }
        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }
        .section h2 {
            font-size: 20px;
            font-weight: 600;
        }
        .salons-count {
            color: #7a6a4a;
            font-size: 13px;
        }

        .salon-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
        }
        .salon-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            overflow: hidden;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        .salon-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 8px 20px rgba(62,42,26,0.15);
        }
        .salon-image {
            width: 100%;
            height: 160px;
            object-fit: cover;
            display: block;
            background: #E8D5BA;
        }
        .salon-info { padding: 14px 16px; }
        .salon-name {
            font-size: 15px;
            font-weight: 600;
            margin-bottom: 4px;
        }
        .salon-loc {
            font-size: 12px;
            color: #7a6a4a;
            margin-bottom: 10px;
        }
        .salon-meta {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
        }
        .stars { color: #D4A85F; }
        .available { color: #2d7a3f; }

        .empty-state {
            text-align: center;
            padding: 60px 24px;
            color: #7a6a4a;
        }
        .empty-state-icon { font-size: 48px; margin-bottom: 12px; }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .hero { padding: 40px 16px; }
            .hero h1 { font-size: 24px; }
            .section { padding: 24px 16px; }
            .salon-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <nav class="navbar">
            <a href="Home.aspx" class="logo">✂ SALON</a>
            <div class="nav-links">
                <a href="Home.aspx">الرئيسية</a>
                <a href="Reservation.aspx">مواعيدي</a>
            </div>
            <div class="user-info">
                <asp:Panel ID="pnlGuest" runat="server">
                    <a href="Login.aspx" style="color:#E8D9C0;text-decoration:none;margin-left:10px;">دخول</a>
                    <a href="Register.aspx" style="color:#D4A85F;text-decoration:none;">حساب جديد</a>
                </asp:Panel>
                <asp:Panel ID="pnlUser" runat="server" Visible="false">
                    مرحباً، <asp:Label ID="lblUserName" runat="server" Style="color:#D4A85F;font-weight:600;" /> |
                    <asp:LinkButton ID="btnLogout" runat="server" 
                                   Text="خروج" 
                                   OnClick="btnLogout_Click"
                                   CssClass="logout-link" />
                </asp:Panel>
            </div>
        </nav>

        <section class="hero">
            <div class="hero-kicker">نظام حجز المواعيد</div>
            <h1>اختر صالونك المفضل<br/>
                <span class="gold">واحجز موعدك الآن</span>
            </h1>
            <p>تصفح أفضل الصالونات في منطقتك واحجز بكل سهولة</p>
        </section>

        <section class="section">
            <div class="section-header">
                <h2>الصالونات المتاحة</h2>
                <span class="salons-count">
                    <asp:Label ID="lblCount" runat="server" Text="0" /> صالون
                </span>
            </div>

            <asp:Repeater ID="rptSalons" runat="server">
                <HeaderTemplate>
                    <div class="salon-grid">
                </HeaderTemplate>
                <ItemTemplate>
                    <a href='Services.aspx?id=<%# Eval("SalonID") %>' class="salon-card">
                        <img src='<%# Eval("ImagePath") %>' 
                             onerror="this.src='images/salon1.jpg'"
                             alt='<%# Eval("SalonName") %>' 
                             class="salon-image" />
                        <div class="salon-info">
                            <div class="salon-name"><%# Eval("SalonName") %></div>
                            <div class="salon-loc">📍 <%# Eval("Location") %></div>
                            <div class="salon-meta">
                                <span class="stars">★★★★★ <%# Eval("Rating") %></span>
                                <span class="available">● متاح</span>
                            </div>
                        </div>
                    </a>
                </ItemTemplate>
                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <div class="empty-state-icon">🏪</div>
                    <p>لا توجد صالونات متاحة حالياً</p>
                </div>
            </asp:Panel>
        </section>

    </form>
</body>
</html>