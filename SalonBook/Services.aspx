<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Services.aspx.cs" Inherits="SalonBook.Services" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>الخدمات — SalonBook</title>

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

        /* ============ القسم العام ============ */
        .section {
            padding: 30px 24px;
            max-width: 900px;
            margin: 0 auto;
        }
        .page-title {
            font-size: 22px;
            font-weight: 600;
            margin-bottom: 4px;
        }
        .page-sub {
            color: #7a6a4a;
            font-size: 13px;
            margin-bottom: 22px;
        }

        /* ============ بطاقات الخدمات ============ */
        .svc-row {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 16px 18px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 10px;
            transition: all 0.2s;
        }
        .svc-row:hover {
            border-color: #D4A85F;
            box-shadow: 0 4px 12px rgba(62,42,26,0.08);
        }
        .svc-info { flex: 1; }
        .svc-name {
            font-size: 15px;
            font-weight: 600;
            margin-bottom: 4px;
            color: #2a1f10;
        }
        .svc-desc {
            font-size: 12px;
            color: #7a6a4a;
            margin-bottom: 4px;
        }
        .svc-time {
            font-size: 11px;
            color: #9a8a6a;
        }
        .svc-right {
            display: flex;
            align-items: center;
            gap: 14px;
        }
        .svc-price {
            color: #D4A85F;
            font-size: 17px;
            font-weight: 700;
        }
        .btn-sm {
            background: #D4A85F;
            color: #3E2A1A;
            border: none;
            padding: 8px 18px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-sm:hover { background: #B8924E; }

        /* ============ Responsive ============ */
        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .menu-btn { display: block; }
            .section { padding: 20px 16px; }
            .svc-row {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            .svc-right {
                width: 100%;
                justify-content: space-between;
            }
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="Home.aspx" class="logo">✂ SALON</a>
        <div class="nav-links">
            <a href="Home.aspx">الرئيسية</a>
            <a href="Reservation.aspx">مواعيدي</a>
        </div>
        <button class="menu-btn">☰</button>
    </nav>

    <form id="form1" runat="server">

        <section class="section">
            <h1 class="page-title">The Royal Cut</h1>
            <p class="page-sub">اختر الخدمة المطلوبة</p>

            <!-- خدمة 1 -->
            <div class="svc-row">
                <div class="svc-info">
                    <div class="svc-name">قص الشعر</div>
                    <div class="svc-desc">تصفيف احترافي حسب الطلب</div>
                    <div class="svc-time">⏱ 30 دقيقة</div>
                </div>
                <div class="svc-right">
                    <span class="svc-price">45 ر.س</span>
                    <a href="ChooseTime.aspx" class="btn-sm">احجز</a>
                </div>
            </div>

            <!-- خدمة 2 -->
            <div class="svc-row">
                <div class="svc-info">
                    <div class="svc-name">قص + لحية</div>
                    <div class="svc-desc">قص الشعر مع تشكيل اللحية</div>
                    <div class="svc-time">⏱ 45 دقيقة</div>
                </div>
                <div class="svc-right">
                    <span class="svc-price">65 ر.س</span>
                    <a href="ChooseTime.aspx" class="btn-sm">احجز</a>
                </div>
            </div>

            <!-- خدمة 3 -->
            <div class="svc-row">
                <div class="svc-info">
                    <div class="svc-name">حلاقة بالموس الساخن</div>
                    <div class="svc-desc">تجربة كلاسيكية راقية</div>
                    <div class="svc-time">⏱ 20 دقيقة</div>
                </div>
                <div class="svc-right">
                    <span class="svc-price">40 ر.س</span>
                    <a href="ChooseTime.aspx" class="btn-sm">احجز</a>
                </div>
            </div>

            <!-- خدمة 4 -->
            <div class="svc-row">
                <div class="svc-info">
                    <div class="svc-name">قصة كلاسيك</div>
                    <div class="svc-desc">قصة تقليدية أنيقة</div>
                    <div class="svc-time">⏱ 25 دقيقة</div>
                </div>
                <div class="svc-right">
                    <span class="svc-price">35 ر.س</span>
                    <a href="ChooseTime.aspx" class="btn-sm">احجز</a>
                </div>
            </div>

        </section>

    </form>
</body>
</html>