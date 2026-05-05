<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Services.aspx.cs" Inherits="SalonBook.Services" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>الخدمات — SalonBook</title>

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
        .salon-header {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 20px 24px;
            margin-bottom: 24px;
            display: flex;
            gap: 18px;
            align-items: center;
        }
        .salon-img {
            width: 80px;
            height: 80px;
            border-radius: 10px;
            object-fit: cover;
            background: #E8D5BA;
        }
        .salon-name {
            font-size: 22px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 4px;
        }
        .salon-location {
            font-size: 13px;
            color: #7a6a4a;
            margin-bottom: 6px;
        }
        .salon-rating { color: #D4A85F; font-size: 12px; }

        .page-sub {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 16px;
            color: #3E2A1A;
        }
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

        .empty-state {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 40px;
            text-align: center;
            color: #7a6a4a;
        }
        .empty-icon { font-size: 36px; margin-bottom: 10px; }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .section { padding: 20px 16px; }
            .svc-row { flex-direction: column; align-items: flex-start; gap: 10px; }
            .svc-right { width: 100%; justify-content: space-between; }
            .salon-header { flex-direction: column; text-align: center; }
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
                    <a href="Login.aspx" style="color:#E8D9C0;text-decoration:none;">دخول</a>
                </asp:Panel>
                <asp:Panel ID="pnlUser" runat="server" Visible="false">
                    <asp:Label ID="lblUserName" runat="server" Style="color:#D4A85F;font-weight:600;" /> |
                    <asp:LinkButton ID="btnLogout" runat="server" 
                                   Text="خروج" 
                                   OnClick="btnLogout_Click"
                                   CssClass="logout-link" />
                </asp:Panel>
            </div>
        </nav>

        <section class="section">

            <a href="Home.aspx" class="back-link">← العودة للصالونات</a>

            <!-- معلومات الصالون -->
            <div class="salon-header">
                <asp:Image ID="imgSalon" runat="server" CssClass="salon-img" />
                <div>
                    <div class="salon-name"><asp:Label ID="lblSalonName" runat="server" /></div>
                    <div class="salon-location">📍 <asp:Label ID="lblSalonLocation" runat="server" /></div>
                    <div class="salon-rating">★ <asp:Label ID="lblSalonRating" runat="server" /></div>
                </div>
            </div>

            <h3 class="page-sub">اختر الخدمة المطلوبة</h3>

            <!-- قائمة الخدمات -->
            <asp:Repeater ID="rptServices" runat="server">
                <ItemTemplate>
                    <div class="svc-row">
                        <div class="svc-info">
                            <div class="svc-name"><%# Eval("ServiceName") %></div>
                            <div class="svc-desc"><%# Eval("Description") %></div>
                            <div class="svc-time">⏱ <%# Eval("Duration") %> دقيقة</div>
                        </div>
                        <div class="svc-right">
                            <span class="svc-price"><%# Eval("Price", "{0:F2}") %> ر.س</span>
                            <a href='ChooseTime.aspx?sid=<%# Eval("SalonID") %>&svc=<%# Eval("ServiceID") %>' 
                               class="btn-sm">احجز</a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <div class="empty-icon">📋</div>
                    <p>لا توجد خدمات متاحة في هذا الصالون</p>
                </div>
            </asp:Panel>

        </section>

    </form>
</body>
</html>