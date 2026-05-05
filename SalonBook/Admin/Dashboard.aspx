<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="SalonBook.Admin.Dashboard" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>لوحة الأدمن — SalonBook</title>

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
        .admin-badge {
            background: #D4A85F;
            color: #3E2A1A;
            padding: 3px 10px;
            border-radius: 4px;
            font-size: 11px;
            font-weight: 700;
            margin-right: 8px;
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

        .container {
            padding: 30px 24px;
            max-width: 1100px;
            margin: 0 auto;
        }
        .page-title {
            font-size: 24px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 6px;
        }
        .page-sub {
            color: #7a6a4a;
            font-size: 13px;
            margin-bottom: 24px;
        }

        /* تنبيه ===== */
        .alert-pending {
            background: #FFF8DC;
            border: 1px solid #D4A85F;
            border-radius: 10px;
            padding: 14px 18px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .alert-content {
            display: flex;
            align-items: center;
            gap: 12px;
        }
        .alert-icon {
            font-size: 24px;
        }
        .alert-title {
            font-size: 14px;
            font-weight: 600;
            color: #8B6F1F;
        }
        .alert-desc {
            font-size: 12px;
            color: #5a4a2e;
            margin-top: 2px;
        }
        .alert-btn {
            background: #D4A85F;
            color: #3E2A1A;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            text-decoration: none;
        }

        /* الإحصائيات ===== */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 14px;
            margin-bottom: 24px;
        }
        .stat-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 20px;
        }
        .stat-icon {
            font-size: 28px;
            margin-bottom: 8px;
        }
        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: #D4A85F;
            margin-bottom: 4px;
        }
        .stat-label {
            font-size: 13px;
            color: #7a6a4a;
        }
        .stat-extra {
            font-size: 11px;
            color: #9a8a6a;
            margin-top: 4px;
        }

        /* الإجراءات ===== */
        .actions-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 14px;
        }
        .action-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 20px;
            text-decoration: none;
            color: inherit;
            display: block;
            transition: all 0.2s;
        }
        .action-card:hover {
            border-color: #D4A85F;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(62,42,26,0.1);
        }
        .action-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 8px;
        }
        .action-icon {
            font-size: 28px;
        }
        .action-title {
            font-size: 15px;
            font-weight: 600;
            color: #3E2A1A;
        }
        .action-desc {
            font-size: 12px;
            color: #7a6a4a;
            line-height: 1.5;
        }
        .badge-count {
            background: #B33A3A;
            color: #fff;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 700;
            margin-right: auto;
        }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .container { padding: 20px 16px; }
            .stats-grid { grid-template-columns: repeat(2, 1fr); }
            .actions-grid { grid-template-columns: 1fr; }
            .alert-pending { flex-direction: column; gap: 12px; align-items: flex-start; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <nav class="navbar">
            <a href="Dashboard.aspx" class="logo">
                ✂ SALON <span class="admin-badge">ADMIN</span>
            </a>
            <div class="nav-links">
                <a href="Dashboard.aspx">لوحة التحكم</a>
                <a href="ApproveSalons.aspx">الصالونات</a>
            </div>
            <div class="user-info">
                <asp:Label ID="lblUserName" runat="server" Style="color:#D4A85F;font-weight:600;" /> |
                <asp:LinkButton ID="btnLogout" runat="server" Text="خروج" 
                               OnClick="btnLogout_Click" CssClass="logout-link" />
            </div>
        </nav>

        <div class="container">

            <h1 class="page-title">لوحة الأدمن</h1>
            <p class="page-sub">نظرة شاملة على النظام والمستخدمين</p>

            <!-- تنبيه الصالونات بانتظار الموافقة -->
            <asp:Panel ID="pnlPendingAlert" runat="server" Visible="false">
                <div class="alert-pending">
                    <div class="alert-content">
                        <div class="alert-icon">⏳</div>
                        <div>
                            <div class="alert-title">
                                لديك <asp:Label ID="lblPendingCount" runat="server" /> صالون بانتظار الموافقة
                            </div>
                            <div class="alert-desc">راجع طلبات تسجيل الصالونات الجديدة</div>
                        </div>
                    </div>
                    <a href="ApproveSalons.aspx" class="alert-btn">مراجعة الآن ←</a>
                </div>
            </asp:Panel>

            <!-- الإحصائيات -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">👥</div>
                    <div class="stat-value"><asp:Label ID="lblCustomers" runat="server" Text="0" /></div>
                    <div class="stat-label">إجمالي العملاء</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">✂</div>
                    <div class="stat-value"><asp:Label ID="lblOwners" runat="server" Text="0" /></div>
                    <div class="stat-label">أصحاب الصالونات</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">🏪</div>
                    <div class="stat-value"><asp:Label ID="lblSalons" runat="server" Text="0" /></div>
                    <div class="stat-label">الصالونات المعتمدة</div>
                    <div class="stat-extra">
                        <asp:Label ID="lblPendingExtra" runat="server" />
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">📋</div>
                    <div class="stat-value"><asp:Label ID="lblReservations" runat="server" Text="0" /></div>
                    <div class="stat-label">إجمالي الحجوزات</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">💰</div>
                    <div class="stat-value"><asp:Label ID="lblRevenue" runat="server" Text="0" /></div>
                    <div class="stat-label">إجمالي الإيرادات (ر.س)</div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">📊</div>
                    <div class="stat-value"><asp:Label ID="lblTotalUsers" runat="server" Text="0" /></div>
                    <div class="stat-label">إجمالي المستخدمين</div>
                </div>
            </div>

            <!-- الإجراءات السريعة -->
            <div class="actions-grid">
                <a href="ApproveSalons.aspx" class="action-card">
                    <div class="action-header">
                        <div class="action-icon">✅</div>
                        <div class="action-title">الموافقة على الصالونات</div>
                        <asp:Label ID="lblPendingBadge" runat="server" 
                                  CssClass="badge-count" Visible="false" />
                    </div>
                    <div class="action-desc">
                        مراجعة طلبات تسجيل الصالونات الجديدة والموافقة عليها
                    </div>
                </a>

                <a href="Dashboard.aspx" class="action-card">
                    <div class="action-header">
                        <div class="action-icon">📈</div>
                        <div class="action-title">التقارير والإحصائيات</div>
                    </div>
                    <div class="action-desc">
                        عرض تقارير شاملة عن أداء النظام والحجوزات
                    </div>
                </a>
            </div>

        </div>

    </form>
</body>
</html>