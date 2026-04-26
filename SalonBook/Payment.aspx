<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="SalonBook.Payment" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>الدفع — SalonBook</title>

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

        /* ============ شريط الخطوات ============ */
        .steps-bar {
            display: flex;
            align-items: center;
            margin-bottom: 28px;
        }
        .step {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 5px;
        }
        .step-c {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            background: #fff;
            border: 2px solid #E8D5BA;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 12px;
            color: #aaa;
        }
        .step-l { font-size: 11px; color: #aaa; }
        .step.done .step-c {
            background: #D4A85F;
            border-color: #D4A85F;
            color: #3E2A1A;
        }
        .step.active .step-c {
            border-color: #D4A85F;
            color: #D4A85F;
        }
        .step.done .step-l, .step.active .step-l {
            color: #3E2A1A;
            font-weight: 600;
        }
        .step-line {
            flex: 1;
            height: 1px;
            background: #E8D5BA;
            margin: 0 8px;
            margin-bottom: 16px;
        }
        .step-line.done { background: #D4A85F; }

        /* ============ الـ Grid ============ */
        .book-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        .section-title {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 12px;
            color: #5a4a2e;
        }

        /* ============ بطاقات الدفع ============ */
        .pay-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 14px 16px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 10px;
            transition: all 0.2s;
        }
        .pay-card:hover, .pay-card.selected {
            border-color: #D4A85F;
            background: #FAF4E2;
        }
        .pay-radio {
            width: 16px;
            height: 16px;
            border-radius: 50%;
            border: 2px solid #E8D5BA;
            flex-shrink: 0;
        }
        .pay-card.selected .pay-radio {
            background: #D4A85F;
            border-color: #D4A85F;
        }
        .pay-name {
            font-size: 13px;
            font-weight: 600;
        }
        .pay-desc {
            font-size: 11px;
            color: #7a6a4a;
        }

        /* ============ ملخص الحجز ============ */
        .summary-box {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 16px;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 12px;
        }
        .summary-row .label { color: #7a6a4a; }
        .divider-line {
            height: 1px;
            background: #E8D5BA;
            margin: 14px 0;
        }
        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .total-label {
            font-size: 14px;
            font-weight: 600;
        }
        .total-price {
            color: #D4A85F;
            font-size: 18px;
            font-weight: 700;
        }

        /* ============ زر التأكيد ============ */
        .btn-gold {
            background: #D4A85F;
            color: #3E2A1A;
            border: none;
            padding: 12px 30px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 18px;
        }
        .btn-gold:hover { background: #B8924E; }

        /* ============ Responsive ============ */
        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .menu-btn { display: block; }
            .section { padding: 20px 16px; }
            .book-grid { grid-template-columns: 1fr; }
            .step-l { display: none; }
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

            <!-- شريط الخطوات -->
            <div class="steps-bar">
                <div class="step done"><div class="step-c">✓</div><div class="step-l">الخدمة</div></div>
                <div class="step-line done"></div>
                <div class="step done"><div class="step-c">✓</div><div class="step-l">الموعد</div></div>
                <div class="step-line done"></div>
                <div class="step active"><div class="step-c">3</div><div class="step-l">الدفع</div></div>
            </div>

            <!-- الـ Grid -->
            <div class="book-grid">

                <!-- طرق الدفع -->
                <div>
                    <div class="section-title">طريقة الدفع</div>

                    <div class="pay-card selected">
                        <div class="pay-radio"></div>
                        <div>
                            <div class="pay-name">💵 دفع عند الوصول</div>
                            <div class="pay-desc">ادفع نقداً في الصالون</div>
                        </div>
                    </div>

                    <div class="pay-card">
                        <div class="pay-radio"></div>
                        <div>
                            <div class="pay-name">💳 بطاقة / مدى</div>
                            <div class="pay-desc">ادفع إلكترونياً الآن</div>
                        </div>
                    </div>
                </div>

                <!-- ملخص الحجز -->
                <div>
                    <div class="section-title">ملخص الحجز</div>
                    <div class="summary-box">
                        <div class="summary-row">
                            <span class="label">الصالون</span>
                            <span>The Royal Cut</span>
                        </div>
                        <div class="summary-row">
                            <span class="label">الخدمة</span>
                            <span>قص الشعر</span>
                        </div>
                        <div class="summary-row">
                            <span class="label">التاريخ</span>
                            <span>السبت 19 أبريل</span>
                        </div>
                        <div class="summary-row">
                            <span class="label">الوقت</span>
                            <span>11:00 ص</span>
                        </div>

                        <div class="divider-line"></div>

                        <div class="total-row">
                            <span class="total-label">الإجمالي</span>
                            <span class="total-price">45 ر.س</span>
                        </div>
                    </div>
                </div>

            </div>

            <!-- زر التأكيد -->
            <asp:Button ID="btnConfirm" runat="server" Text="تأكيد الحجز" CssClass="btn-gold" />

        </section>

    </form>
</body>
</html>
