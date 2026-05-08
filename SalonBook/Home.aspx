<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="SalonBook.Home" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>SalonBook — الرئيسية</title>

    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Arial;
            background: #F5EDE0;
            color: #2a1f10;
            direction: rtl;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        form {
            display: flex;
            flex-direction: column;
            flex: 1;
            min-height: 100vh;
        }
        .section {
            flex: 1;
        }

        /* ====== Navbar ====== */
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
        .nav-links a:hover, .nav-links a.active { color: #D4A85F; }
        .user-info { color: #E8D9C0; font-size: 13px; }
        .logout-link {
            color: #D4A85F !important;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 13px;
            text-decoration: none;
        }
        .login-btn {
            background: #D4A85F;
            color: #3E2A1A;
            padding: 7px 14px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        /* ====== Hero ====== */
        .hero {
            background: linear-gradient(135deg, #3E2A1A 0%, #5C3D27 100%);
            color: #fff;
            padding: 60px 24px;
            text-align: center;
        }
        .hero h1 {
            font-size: 32px;
            margin-bottom: 10px;
        }
        .hero h1 span { color: #D4A85F; }
        .hero p {
            font-size: 15px;
            color: #E8D9C0;
            max-width: 600px;
            margin: 0 auto;
        }

        /* ====== Section ====== */
        .section {
            padding: 40px 24px;
            max-width: 1100px;
            margin: 0 auto;
            width: 100%;
        }
        .section-title {
            font-size: 22px;
            font-weight: 700;
            margin-bottom: 6px;
            color: #3E2A1A;
            text-align: center;
        }
        .section-sub {
            color: #7a6a4a;
            font-size: 13px;
            text-align: center;
            margin-bottom: 26px;
        }

        /* ====== Salon Cards ====== */
        .salons-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 18px;
        }
        .salon-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.2s;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        .salon-card:hover {
            border-color: #D4A85F;
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(62,42,26,0.1);
        }
        .salon-img {
            height: 180px;
            background: linear-gradient(135deg, #D4A85F 0%, #B8924E 100%);
            overflow: hidden;
            position: relative;
        }
        .salon-img img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }
        .salon-body {
            padding: 16px;
        }
        .salon-name {
            font-size: 16px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 4px;
        }
        .salon-loc {
            font-size: 12px;
            color: #7a6a4a;
            margin-bottom: 8px;
        }
        .salon-desc {
            font-size: 12px;
            color: #5a4a2e;
            line-height: 1.5;
            margin-bottom: 10px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .salon-rating {
            font-size: 13px;
            color: #D4A85F;
            font-weight: 600;
        }
        .salon-rating::before { content: "★ "; }

        .empty-state {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 60px 24px;
            text-align: center;
            color: #7a6a4a;
        }

        /* ====== Footer ====== */
        footer {
            background: #3E2A1A;
            color: #E8D9C0;
            padding: 30px 24px 0;
            margin: 0;
        }
        .footer-content {
            max-width: 1100px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 30px;
            padding-bottom: 24px;
            border-bottom: 1px solid #5C3D27;
        }
        .footer-col h3 {
            color: #D4A85F;
            font-size: 16px;
            margin-bottom: 14px;
            font-weight: 700;
        }
        .footer-col p {
            font-size: 13px;
            line-height: 1.7;
            color: #C8B89A;
        }
        .footer-logo {
            color: #D4A85F;
            font-size: 22px;
            letter-spacing: 2px;
            font-weight: 700;
            margin-bottom: 10px;
        }
        .contact-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            margin-bottom: 8px;
            color: #C8B89A;
        }
        .contact-item .icon {
            color: #D4A85F;
            font-size: 14px;
        }
        .footer-col a {
            color: #C8B89A;
            text-decoration: none;
            font-size: 13px;
            display: block;
            margin-bottom: 8px;
            transition: color 0.2s;
        }
        .footer-col a:hover { color: #D4A85F; }
        .footer-bottom {
            text-align: center;
            padding: 16px 24px;
            font-size: 12px;
            color: #9a8a6a;
            margin: 0;
        }
        .footer-bottom strong { color: #D4A85F; }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .hero { padding: 40px 16px; }
            .hero h1 { font-size: 24px; }
            .section { padding: 30px 16px; }
            .footer-content { grid-template-columns: 1fr; gap: 24px; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <!-- ============ Navbar ============ -->
        <nav class="navbar">
            <div class="user-info">
                <asp:Panel ID="pnlGuest" runat="server">
                    <a href="Login.aspx" class="login-btn">تسجيل دخول</a>
                </asp:Panel>
                <asp:Panel ID="pnlUser" runat="server" Visible="false">
                    <asp:Label ID="lblUserName" runat="server" 
                              Style="color:#D4A85F;font-weight:600;" /> |
                    <asp:LinkButton ID="btnLogout" runat="server" Text="خروج" 
                                   OnClick="btnLogout_Click" CssClass="logout-link" />
                </asp:Panel>
            </div>
            <div class="nav-links">
                <a href="Home.aspx" class="active">الرئيسية</a>
                <asp:HyperLink ID="lnkMyReservations" runat="server" 
                               NavigateUrl="Reservation.aspx" Text="مواعيدي" />
            </div>
            <a href="Home.aspx" class="logo">✂ SALON</a>
        </nav>

        <!-- ============ Hero ============ -->
        <section class="hero">
            <h1>أهلاً بك في <span>SALONBOOK</span></h1>
            <p>احجز موعدك في أفضل الصالونات بضغطة زر — وفّر وقتك واختر الأفضل</p>
        </section>

        <!-- ============ Salons ============ -->
        <section class="section">
            <h2 class="section-title">صالوناتنا</h2>
            <p class="section-sub">اختر الصالون المناسب من قائمة الصالونات المعتمدة</p>

            <asp:Repeater ID="rptSalons" runat="server">
                <HeaderTemplate>
                    <div class="salons-grid">
                </HeaderTemplate>
                <ItemTemplate>
                    <a href='<%# "Services.aspx?id=" + Eval("SalonID") %>' class="salon-card">
                        <div class="salon-img">
                            <img src='<%# Eval("ImagePath") %>' 
                                 onerror="this.style.display='none';"
                                 alt="" />
                        </div>
                        <div class="salon-body">
                            <div class="salon-name"><%# Eval("SalonName") %></div>
                            <div class="salon-loc">📍 <%# Eval("Location") %></div>
                            <div class="salon-desc"><%# Eval("Description") %></div>
                            <div class="salon-rating"><%# Eval("Rating", "{0:F1}") %></div>
                        </div>
                    </a>
                </ItemTemplate>
                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    💈 لا توجد صالونات معتمدة حالياً
                </div>
            </asp:Panel>
        </section>

        <!-- ============ Footer ============ -->
        <footer>
            <div class="footer-content">
                <div class="footer-col">
                    <div class="footer-logo">✂ SALONBOOK</div>
                    <p> المشروع للعرض فقط    ,
                        منصة إلكترونية متكاملة لحجز مواعيد الصالونات الرجالية في المملكة العربية السعودية. 
                        نوفر لك تجربة سهلة وسريعة لاختيار الصالون المفضل وحجز موعدك بضغطة زر، 
                        مع إدارة كاملة للمواعيد والخدمات والمدفوعات.
                    </p>
                </div>

                <div class="footer-col">
                    <h3>تواصل معنا</h3>
                    <div class="contact-item">
                        <span class="icon">📧</span>
                        <span>info@salonbook.sa</span>
                    </div>
                    <div class="contact-item">
                        <span class="icon">📞</span>
                        <span>0555555555</span>
                    </div>
                    <div class="contact-item">
                        <span class="icon">📍</span>
                        <span>الرياض، المملكة العربية السعودية</span>
                    </div>
                    <div class="contact-item">
                        <span class="icon">⏰</span>
                        <span>السبت - الخميس: 9 ص - 9 م</span>
                    </div>
                </div>

                <div class="footer-col">
                    <h3>روابط سريعة</h3>
                    <a href="Home.aspx">الرئيسية</a>
                    <a href="Login.aspx">تسجيل الدخول</a>
                    <a href="Register.aspx">إنشاء حساب</a>
                    <a href="Reservation.aspx">مواعيدي</a>
                </div>
            </div>

            <div class="footer-bottom">
                © 2026 <strong>SALONBOOK</strong> — جميع الحقوق محفوظة. 
                صُمم وطُور كمشروع تخرج
            </div>
        </footer>

    </form>
</body>
</html>