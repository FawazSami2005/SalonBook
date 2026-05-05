<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ChooseTime.aspx.cs" Inherits="SalonBook.ChooseTime" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>اختر الموعد — SalonBook</title>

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
            max-width: 900px;
            margin: 0 auto;
        }
        .back-link {
            display: inline-block;
            color: #7a6a4a;
            text-decoration: none;
            font-size: 13px;
            margin-bottom: 14px;
        }
        .back-link:hover { color: #D4A85F; }

        /* خطوات */
        .steps-bar {
            display: flex;
            align-items: center;
            margin-bottom: 28px;
        }
        .step { display: flex; flex-direction: column; align-items: center; gap: 5px; }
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
        .step.done .step-c { background: #D4A85F; border-color: #D4A85F; color: #3E2A1A; }
        .step.active .step-c { border-color: #D4A85F; color: #D4A85F; }
        .step.done .step-l, .step.active .step-l { color: #3E2A1A; font-weight: 600; }
        .step-line { flex: 1; height: 1px; background: #E8D5BA; margin: 0 8px 16px; }
        .step-line.done { background: #D4A85F; }

        /* ملخص */
        .booking-info {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 14px 16px;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .info-label { font-size: 11px; color: #7a6a4a; margin-bottom: 2px; }
        .info-value { font-size: 14px; font-weight: 600; }
        .price-tag { color: #D4A85F; font-size: 17px; font-weight: 700; }

        /* التواريخ */
        .section-title {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 12px;
            color: #5a4a2e;
        }
        .dates-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 8px;
            margin-bottom: 24px;
        }
        .date-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 8px;
            padding: 10px 6px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
        }
        .date-card:hover {
            border-color: #D4A85F;
            background: #FAF4E2;
        }
        .date-card.selected {
            background: #D4A85F;
            border-color: #D4A85F;
            color: #3E2A1A;
        }
        .date-day { font-size: 10px; color: #9a8a6a; margin-bottom: 2px; }
        .date-num { font-size: 16px; font-weight: 700; }
        .date-month { font-size: 10px; color: #9a8a6a; margin-top: 2px; }
        .date-card.selected .date-day,
        .date-card.selected .date-month { color: #3E2A1A; }

        /* الأوقات */
        .times-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 10px;
            margin-bottom: 24px;
        }
        .time-slot {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 8px;
            padding: 10px 8px;
            text-align: center;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.2s;
        }
        .time-slot:hover {
            border-color: #D4A85F;
            background: #FAF4E2;
        }
        .time-slot.selected {
            background: #D4A85F;
            border-color: #D4A85F;
            color: #3E2A1A;
            font-weight: 600;
        }
        .time-slot.booked {
            background: #E0D6BC;
            color: #a99c7a;
            cursor: not-allowed;
            text-decoration: line-through;
        }

        /* الأزرار */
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
        .btn-gold:disabled { background: #E8D5BA; cursor: not-allowed; color: #9a8a6a; }

        .empty-state {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 30px;
            text-align: center;
            color: #7a6a4a;
            font-size: 13px;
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

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .section { padding: 20px 16px; }
            .step-l { display: none; }
            .dates-grid { grid-template-columns: repeat(4, 1fr); }
            .times-grid { grid-template-columns: repeat(3, 1fr); }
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

            <a href="javascript:history.back()" class="back-link">← رجوع</a>

            <!-- خطوات -->
            <div class="steps-bar">
                <div class="step done"><div class="step-c">✓</div><div class="step-l">الخدمة</div></div>
                <div class="step-line done"></div>
                <div class="step active"><div class="step-c">2</div><div class="step-l">الموعد</div></div>
                <div class="step-line"></div>
                <div class="step"><div class="step-c">3</div><div class="step-l">الدفع</div></div>
            </div>

            <!-- رسالة خطأ -->
            <asp:Label ID="lblError" runat="server" CssClass="msg-error" Visible="false" />

            <!-- ملخص الخدمة -->
            <div class="booking-info">
                <div>
                    <div class="info-label">الخدمة</div>
                    <div class="info-value"><asp:Label ID="lblServiceName" runat="server" /></div>
                </div>
                <div>
                    <div class="info-label">المدة</div>
                    <div class="info-value"><asp:Label ID="lblDuration" runat="server" /> دقيقة</div>
                </div>
                <div class="price-tag">
                    <asp:Label ID="lblPrice" runat="server" /> ر.س
                </div>
            </div>

            <!-- التواريخ -->
            <div class="section-title">📅 اختر التاريخ</div>
            <asp:Repeater ID="rptDates" runat="server" OnItemCommand="rptDates_ItemCommand">
                <HeaderTemplate>
                    <div class="dates-grid">
                </HeaderTemplate>
                <ItemTemplate>
                    <asp:LinkButton runat="server" CommandName="SelectDate"
                                   CommandArgument='<%# Eval("SlotDate", "{0:yyyy-MM-dd}") %>'
                                   CssClass='<%# GetDateClass(Eval("SlotDate")) %>'
                                   Style="text-decoration:none;color:inherit;display:block;">
                        <div class="date-day"><%# GetDayName(Eval("SlotDate")) %></div>
                        <div class="date-num"><%# Eval("SlotDate", "{0:dd}") %></div>
                        <div class="date-month"><%# GetMonthName(Eval("SlotDate")) %></div>
                    </asp:LinkButton>
                </ItemTemplate>
                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNoDates" runat="server" Visible="false">
                <div class="empty-state">
                    📅 لا توجد مواعيد متاحة حالياً، الرجاء التواصل مع الصالون
                </div>
            </asp:Panel>

            <!-- الأوقات -->
            <asp:Panel ID="pnlTimes" runat="server" Visible="false">
                <div class="section-title">🕐 اختر الوقت</div>
                <asp:Repeater ID="rptTimes" runat="server" OnItemCommand="rptTimes_ItemCommand">
                    <HeaderTemplate>
                        <div class="times-grid">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <asp:LinkButton runat="server" 
                                       CommandName="SelectTime"
                                       CommandArgument='<%# Eval("SlotID") %>'
                                       Enabled='<%# !(bool)Eval("IsBooked") %>'
                                       CssClass='<%# GetTimeClass(Eval("SlotID"), Eval("IsBooked")) %>'
                                       Style="text-decoration:none;color:inherit;display:block;">
                            <%# FormatTime(Eval("SlotTime")) %>
                        </asp:LinkButton>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>
            </asp:Panel>

            <!-- زر المتابعة -->
            <div class="actions">
                <asp:Button ID="btnContinue" runat="server" 
                           Text="متابعة للدفع ←" 
                           CssClass="btn-gold"
                           Enabled="false"
                           OnClick="btnContinue_Click" />
            </div>

            <!-- حقول مخفية -->
            <asp:HiddenField ID="hdnSelectedDate" runat="server" />
            <asp:HiddenField ID="hdnSelectedSlot" runat="server" />

        </section>

    </form>
</body>
</html>