<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="SalonBook.Payment" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>الدفع — SalonBook</title>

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
        .user-info { color: #E8D9C0; font-size: 13px; }
        .logout-link {
            color: #D4A85F !important;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 13px;
            text-decoration: none;
        }
        .section {
            padding: 30px 24px;
            max-width: 800px;
            margin: 0 auto;
        }
        .steps-bar { display: flex; align-items: center; margin-bottom: 28px; }
        .step { display: flex; flex-direction: column; align-items: center; gap: 5px; }
        .step-c {
            width: 30px; height: 30px; border-radius: 50%;
            background: #fff; border: 2px solid #E8D5BA;
            display: flex; align-items: center; justify-content: center;
            font-size: 12px; color: #aaa;
        }
        .step-l { font-size: 11px; color: #aaa; }
        .step.done .step-c { background: #D4A85F; border-color: #D4A85F; color: #3E2A1A; }
        .step.active .step-c { border-color: #D4A85F; color: #D4A85F; }
        .step.done .step-l, .step.active .step-l { color: #3E2A1A; font-weight: 600; }
        .step-line { flex: 1; height: 1px; background: #E8D5BA; margin: 0 8px 16px; }
        .step-line.done { background: #D4A85F; }

        .grid-2 {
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

        .pay-card {
            background: #fff;
            border: 2px solid #E8D5BA;
            border-radius: 10px;
            padding: 14px 16px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 10px;
            transition: all 0.2s;
        }
        .pay-card:hover { border-color: #D4A85F; }
        .pay-card.selected {
            border-color: #D4A85F;
            background: #FAF4E2;
        }
        .pay-radio {
            width: 18px;
            height: 18px;
            border-radius: 50%;
            border: 2px solid #E8D5BA;
            flex-shrink: 0;
        }
        .pay-card.selected .pay-radio {
            background: #D4A85F;
            border-color: #D4A85F;
        }
        .pay-name {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 2px;
        }
        .pay-desc { font-size: 12px; color: #7a6a4a; }

        .summary-box {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 18px;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 13px;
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
        .total-label { font-size: 14px; font-weight: 600; }
        .total-price { color: #D4A85F; font-size: 20px; font-weight: 700; }

        .actions {
            display: flex;
            justify-content: space-between;
            gap: 12px;
            margin-top: 24px;
        }
        .btn-gold {
            background: #D4A85F;
            color: #3E2A1A;
            border: none;
            padding: 12px 30px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-gold:hover { background: #B8924E; }
        .btn-back {
            background: #fff;
            color: #5a4a2e;
            border: 1px solid #E8D5BA;
            padding: 12px 24px;
            border-radius: 8px;
            font-size: 14px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .msg-error {
            background: #FAE5E5;
            color: #B33A3A;
            padding: 12px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
            display: block;
        }
        .msg-success {
            background: #D4E8DA;
            color: #2d7a3f;
            padding: 12px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
            display: block;
        }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .section { padding: 20px 16px; }
            .step-l { display: none; }
            .grid-2 { grid-template-columns: 1fr; }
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
                <asp:Label ID="lblUserName" runat="server" Style="color:#D4A85F;font-weight:600;" /> |
                <asp:LinkButton ID="btnLogout" runat="server" Text="خروج" 
                               OnClick="btnLogout_Click" CssClass="logout-link" />
            </div>
        </nav>

        <section class="section">

            <!-- الخطوات -->
            <div class="steps-bar">
                <div class="step done"><div class="step-c">✓</div><div class="step-l">الخدمة</div></div>
                <div class="step-line done"></div>
                <div class="step done"><div class="step-c">✓</div><div class="step-l">الموعد</div></div>
                <div class="step-line done"></div>
                <div class="step active"><div class="step-c">3</div><div class="step-l">الدفع</div></div>
            </div>

            <!-- رسائل -->
            <asp:Label ID="lblError"   runat="server" CssClass="msg-error"   Visible="false" />
            <asp:Label ID="lblSuccess" runat="server" CssClass="msg-success" Visible="false" />

            <div class="grid-2">

                <!-- طرق الدفع -->
                <div>
                    <div class="section-title">طريقة الدفع</div>

                    <asp:LinkButton ID="lnkCash" runat="server"
                                   OnClick="lnkCash_Click"
                                   CssClass="pay-card selected"
                                   Style="text-decoration:none;color:inherit;">
                        <div class="pay-radio"></div>
                        <div>
                            <div class="pay-name">💵 دفع عند الوصول</div>
                            <div class="pay-desc">ادفع نقداً في الصالون</div>
                        </div>
                    </asp:LinkButton>

                    <asp:LinkButton ID="lnkCard" runat="server"
                                   OnClick="lnkCard_Click"
                                   CssClass="pay-card"
                                   Style="text-decoration:none;color:inherit;">
                        <div class="pay-radio"></div>
                        <div>
                            <div class="pay-name">💳 بطاقة / مدى</div>
                            <div class="pay-desc">ادفع إلكترونياً الآن</div>
                        </div>
                    </asp:LinkButton>

                    <asp:HiddenField ID="hdnPaymentMethod" runat="server" Value="Cash" />
                </div>

                <!-- ملخص الحجز -->
                <div>
                    <div class="section-title">ملخص الحجز</div>
                    <div class="summary-box">
                        <div class="summary-row">
                            <span class="label">الصالون</span>
                            <span><asp:Label ID="lblSalonName" runat="server" /></span>
                        </div>
                        <div class="summary-row">
                            <span class="label">الخدمة</span>
                            <span><asp:Label ID="lblServiceName" runat="server" /></span>
                        </div>
                        <div class="summary-row">
                            <span class="label">التاريخ</span>
                            <span><asp:Label ID="lblDate" runat="server" /></span>
                        </div>
                        <div class="summary-row">
                            <span class="label">الوقت</span>
                            <span><asp:Label ID="lblTime" runat="server" /></span>
                        </div>
                        <div class="divider-line"></div>
                        <div class="total-row">
                            <span class="total-label">الإجمالي</span>
                            <span class="total-price"><asp:Label ID="lblTotal" runat="server" /> ر.س</span>
                        </div>
                    </div>
                </div>

            </div>

            <div class="actions">
                <a href="javascript:history.back()" class="btn-back">← رجوع</a>
                <asp:Button ID="btnConfirm" runat="server" 
                           Text="تأكيد الحجز ✓" 
                           CssClass="btn-gold"
                           OnClick="btnConfirm_Click" />
            </div>

        </section>

    </form>
</body>
</html>