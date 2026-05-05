<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="SalonBook.Owner.Dashboard" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>لوحة التحكم — صاحب الصالون</title>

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
        .user-info {
            color: #E8D9C0;
            font-size: 13px;
        }
        .user-info span { color: #D4A85F; font-weight: 600; }
        .logout-link {
            color: #D4A85F !important;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 13px;
            text-decoration: none;
        }
        .container {
            padding: 30px 24px;
            max-width: 1100px;
            margin: 0 auto;
        }
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
        }
        .page-title {
            font-size: 24px;
            font-weight: 700;
            color: #3E2A1A;
        }
        .page-sub {
            color: #7a6a4a;
            font-size: 13px;
            margin-top: 4px;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 14px;
            margin-bottom: 24px;
        }
        .stat-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 18px;
            text-align: center;
        }
        .stat-icon { font-size: 26px; margin-bottom: 6px; }
        .stat-value {
            font-size: 26px;
            font-weight: 700;
            color: #D4A85F;
            margin-bottom: 4px;
        }
        .stat-label { font-size: 12px; color: #7a6a4a; }
        .salon-info-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
        }
        .salon-info-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 18px;
            padding-bottom: 14px;
            border-bottom: 1px solid #E8D5BA;
        }
        .salon-name {
            font-size: 20px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 4px;
        }
        .salon-loc {
            font-size: 13px;
            color: #7a6a4a;
            margin-bottom: 8px;
        }
        .salon-desc {
            font-size: 13px;
            color: #5a4a2e;
            line-height: 1.6;
        }
        .approval-badge {
            display: inline-block;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        .approved { background: #D4E8DA; color: #2d7a3f; }
        .pending  { background: #F0E2B8; color: #8B6F1F; }
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
        }
        .action-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 18px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
            text-decoration: none;
            color: inherit;
            display: block;
        }
        .action-card:hover {
            border-color: #D4A85F;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(62,42,26,0.1);
        }
        .action-icon { font-size: 28px; margin-bottom: 8px; }
        .action-title {
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 4px;
            color: #3E2A1A;
        }
        .action-desc { font-size: 12px; color: #7a6a4a; }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .container { padding: 20px 16px; }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .actions-grid { grid-template-columns: 1fr; }
            .salon-info-header { flex-direction: column; gap: 10px; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <!-- شريط التنقل (داخل الـ form) -->
        <nav class="navbar">
            <a href="Dashboard.aspx" class="logo">✂ SALON</a>
            <div class="nav-links">
                <a href="Dashboard.aspx">لوحة التحكم</a>
                <a href="ManageServices.aspx">الخدمات</a>
            </div>
            <div class="user-info">
                مرحباً، <span><asp:Label ID="lblUserName" runat="server" /></span> |
                <asp:LinkButton ID="btnLogout" runat="server" 
                               Text="خروج" 
                               OnClick="btnLogout_Click"
                               CssClass="logout-link" />
            </div>
        </nav>

        <div class="container">

            <div class="page-header">
                <div>
                    <h1 class="page-title">لوحة التحكم</h1>
                    <p class="page-sub">إدارة صالونك وخدماتك ومواعيدك</p>
                </div>
            </div>

            <!-- الإحصائيات -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">📊</div>
                    <div class="stat-value"><asp:Label ID="lblTotalBookings" runat="server" Text="0" /></div>
                    <div class="stat-label">إجمالي الحجوزات</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">✅</div>
                    <div class="stat-value"><asp:Label ID="lblConfirmed" runat="server" Text="0" /></div>
                    <div class="stat-label">حجوزات مؤكدة</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">⏳</div>
                    <div class="stat-value"><asp:Label ID="lblPending" runat="server" Text="0" /></div>
                    <div class="stat-label">قيد الانتظار</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">💰</div>
                    <div class="stat-value"><asp:Label ID="lblRevenue" runat="server" Text="0" /></div>
                    <div class="stat-label">الإيرادات (ر.س)</div>
                </div>
            </div>

            <!-- معلومات الصالون -->
            <div class="salon-info-card">
                <div class="salon-info-header">
                    <div>
                        <div class="salon-name"><asp:Label ID="lblSalonName" runat="server" /></div>
                        <div class="salon-loc">📍 <asp:Label ID="lblSalonLoc" runat="server" /></div>
                        <div class="salon-desc"><asp:Label ID="lblSalonDesc" runat="server" /></div>
                    </div>
                    <asp:Label ID="lblApproval" runat="server" CssClass="approval-badge" />
                </div>
                <div style="font-size:13px;color:#7a6a4a;">
                    عدد الخدمات: <strong><asp:Label ID="lblServicesCount" runat="server" Text="0" /></strong>
                </div>
            </div>

            <!-- الإجراءات -->
            <div class="actions-grid">
                <a href="ManageServices.aspx" class="action-card">
                    <div class="action-icon">✂</div>
                    <div class="action-title">إدارة الخدمات</div>
                    <div class="action-desc">إضافة وحذف خدمات الصالون</div>
                </a>
                <a href="#" class="action-card">
                    <div class="action-icon">📋</div>
                    <div class="action-title">الحجوزات</div>
                    <div class="action-desc">عرض ومتابعة الحجوزات</div>
                </a>
            </div>

        </div>

    </form>
</body>
</html>