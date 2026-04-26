<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="SalonBook.Home" %>



<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>الرئيسية — SalonBook</title>

    <style>
        /* ============ عام ============ */
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Tahoma, Arial;
            background: #F5EDE0;
            color: #2a1f10;
            direction: rtl;
            min-height: 100vh;
        }

        /* ============ شريط التنقل ============ */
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
        .menu-btn {
            display: none;
            background: none;
            border: none;
            color: #D4A85F;
            font-size: 22px;
            cursor: pointer;
        }

        /* ============ قسم الترحيب ============ */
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

        /* ============ الأقسام ============ */
        .section {
            padding: 40px 24px;
            max-width: 1100px;
            margin: 0 auto;
        }
        .section h2 {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        /* ============ بطاقات الصالونات ============ */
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

        /* ============ Responsive ============ */
        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .menu-btn { display: block; }
            .hero { padding: 40px 16px; }
            .hero h1 { font-size: 24px; }
            .section { padding: 24px 16px; }
            .salon-grid { grid-template-columns: 1fr; }
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="Home.aspx" class="logo">✂ SALON</a>
        <div class="nav-links">
            <a href="Home.aspx">الرئيسية</a>
            <a href="Login.aspx">دخول</a>
            <a href="Register.aspx">حساب جديد</a>
        </div>
        <button class="menu-btn">☰</button>
    </nav>

    <form id="form1" runat="server">

        <!-- قسم الترحيب -->
        <section class="hero">
            <div class="hero-kicker">نظام حجز المواعيد</div>
            <h1>اختر صالونك المفضل<br/>
                <span class="gold">واحجز موعدك الآن</span>
            </h1>
            <p>تصفح أفضل الصالونات في منطقتك واحجز بكل سهولة</p>
        </section>

        <!-- قائمة الصالونات -->
        <section class="section">
            <h2>الصالونات المتاحة</h2>

            <div class="salon-grid">

                <!-- صالون 1 -->
                <a href="Services.aspx" class="salon-card">
                    <img src="Images/salon1.jpg" alt="The Royal Cut" class="salon-image" />
                    <div class="salon-info">
                        <div class="salon-name">The Royal Cut</div>
                        <div class="salon-loc">الرياض — العليا</div>
                        <div class="salon-meta">
                            <span class="stars">★★★★★ 4.9</span>
                            <span class="available">● متاح</span>
                        </div>
                    </div>
                </a>

                <!-- صالون 2 -->
                <a href="Services.aspx" class="salon-card">
                    <img src="Images/salon2.jpg" alt="Classic Blades" class="salon-image" />
                    <div class="salon-info">
                        <div class="salon-name">Classic Blades</div>
                        <div class="salon-loc">الرياض — النزهة</div>
                        <div class="salon-meta">
                            <span class="stars">★★★★☆ 4.7</span>
                            <span class="available">● متاح</span>
                        </div>
                    </div>
                </a>

                <!-- صالون 3 -->
                <a href="Services.aspx" class="salon-card">
                    <img src="Images/salon3.jpg" alt="Gold Studio" class="salon-image" />
                    <div class="salon-info">
                        <div class="salon-name">Gold Studio</div>
                        <div class="salon-loc">الرياض — الملقا</div>
                        <div class="salon-meta">
                            <span class="stars">★★★★★ 5.0</span>
                            <span class="available">● متاح</span>
                        </div>
                    </div>
                </a>

            </div>
        </section>

    </form>
</body>
</html>
