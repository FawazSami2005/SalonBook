<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reservation.aspx.cs" Inherits="SalonBook.Reservation" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>مواعيدي — SalonBook</title>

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

        /* ============ القسم ============ */
        .section {
            padding: 30px 24px;
            max-width: 900px;
            margin: 0 auto;
        }
        .header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
        }
        .page-title {
            font-size: 22px;
            font-weight: 600;
        }
        .btn-gold {
            background: #D4A85F;
            color: #3E2A1A;
            border: none;
            padding: 9px 18px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn-gold:hover { background: #B8924E; }

        /* ============ بطاقة الموعد ============ */
        .appt-row {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 16px 18px;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .appt-left {
            display: flex;
            gap: 14px;
            align-items: center;
        }
        .appt-icon {
            width: 42px;
            height: 42px;
            background: #FAF4E2;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }
        .appt-name {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 3px;
            color: #2a1f10;
        }
        .appt-detail {
            font-size: 12px;
            color: #7a6a4a;
        }
        .appt-detail-light {
            font-size: 11px;
            color: #9a8a6a;
            margin-top: 2px;
        }

        /* ============ الشارات ============ */
        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
        }
        .badge-ok {
            background: #D4E8DA;
            color: #2d7a3f;
        }
        .badge-wait {
            background: #F0E2B8;
            color: #8B6F1F;
        }
        .badge-cancel {
            background: #FAE5E5;
            color: #B33A3A;
        }
        .appt-cancelled { opacity: 0.6; }

        /* ============ Responsive ============ */
        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .menu-btn { display: block; }
            .section { padding: 20px 16px; }
            .appt-row {
                flex-direction: column;
                align-items: flex-start;
                gap: 12px;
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

            <div class="header-row">
                <h1 class="page-title">مواعيدي</h1>
                <a href="Home.aspx" class="btn-gold">+ حجز جديد</a>
            </div>

            <!-- موعد مؤكد -->
            <div class="appt-row">
                <div class="appt-left">
                    <div class="appt-icon">💈</div>
                    <div>
                        <div class="appt-name">The Royal Cut</div>
                        <div class="appt-detail">قص الشعر • السبت 19 أبريل 2026</div>
                        <div class="appt-detail-light">11:00 ص • 45 ر.س</div>
                    </div>
                </div>
                <span class="badge badge-ok">مؤكد</span>
            </div>

            <!-- موعد قيد الانتظار -->
            <div class="appt-row">
                <div class="appt-left">
                    <div class="appt-icon">✂</div>
                    <div>
                        <div class="appt-name">Classic Blades</div>
                        <div class="appt-detail">قص + لحية • الإثنين 7 أبريل 2026</div>
                        <div class="appt-detail-light">2:00 م • 65 ر.س</div>
                    </div>
                </div>
                <span class="badge badge-wait">قيد الانتظار</span>
            </div>

            <!-- موعد ملغي -->
            <div class="appt-row appt-cancelled">
                <div class="appt-left">
                    <div class="appt-icon">🏪</div>
                    <div>
                        <div class="appt-name">Gold Studio</div>
                        <div class="appt-detail">حلاقة بالموس • السبت 1 مارس 2026</div>
                        <div class="appt-detail-light">10:00 ص • 40 ر.س</div>
                    </div>
                </div>
                <span class="badge badge-cancel">ملغي</span>
            </div>

        </section>

    </form>
</body>
</html>