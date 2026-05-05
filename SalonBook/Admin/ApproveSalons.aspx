<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ApproveSalons.aspx.cs" Inherits="SalonBook.Admin.ApproveSalons" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>الموافقة على الصالونات — SalonBook</title>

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
        .nav-links a.active { color: #D4A85F; }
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
            max-width: 1000px;
            margin: 0 auto;
        }
        .back-link {
            display: inline-block;
            color: #7a6a4a;
            text-decoration: none;
            font-size: 13px;
            margin-bottom: 14px;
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

        /* الرسائل */
        .msg-success {
            background: #D4E8DA;
            color: #2d7a3f;
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
            font-weight: 500;
            display: block;
        }

        /* بطاقة الصالون */
        .salon-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 14px;
        }
        .salon-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid #F5EDE0;
        }
        .salon-name {
            font-size: 18px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 4px;
        }
        .salon-loc {
            font-size: 13px;
            color: #7a6a4a;
        }
        .pending-badge {
            background: #F0E2B8;
            color: #8B6F1F;
            padding: 5px 14px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
        }
        .salon-desc {
            font-size: 13px;
            color: #5a4a2e;
            margin-bottom: 14px;
            line-height: 1.6;
        }
        .owner-info {
            background: #FAF4E2;
            border-radius: 8px;
            padding: 10px 14px;
            margin-bottom: 14px;
            font-size: 12px;
            color: #5a4a2e;
        }
        .owner-info strong { color: #3E2A1A; }
        .owner-info-row {
            display: flex;
            gap: 14px;
            margin-top: 4px;
        }

        /* الأزرار */
        .actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }
        .btn-approve {
            background: #2d7a3f;
            color: #fff;
            border: none;
            padding: 8px 18px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-approve:hover { background: #245F32; }
        .btn-reject {
            background: #B33A3A;
            color: #fff;
            border: none;
            padding: 8px 18px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-reject:hover { background: #8F2E2E; }

        /* فاضي */
        .empty-state {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 60px 24px;
            text-align: center;
        }
        .empty-icon { font-size: 48px; margin-bottom: 12px; }
        .empty-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 6px;
            color: #3E2A1A;
        }
        .empty-desc {
            font-size: 13px;
            color: #7a6a4a;
        }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .container { padding: 20px 16px; }
            .salon-header { flex-direction: column; gap: 10px; }
            .owner-info-row { flex-direction: column; gap: 4px; }
            .actions { flex-direction: column; }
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
                <a href="ApproveSalons.aspx" class="active">الصالونات</a>
            </div>
            <div class="user-info">
                <asp:LinkButton ID="btnLogout" runat="server" Text="خروج" 
                               OnClick="btnLogout_Click" CssClass="logout-link" />
            </div>
        </nav>

        <div class="container">

            <a href="Dashboard.aspx" class="back-link">← العودة للوحة التحكم</a>

            <h1 class="page-title">الموافقة على الصالونات</h1>
            <p class="page-sub">مراجعة طلبات تسجيل الصالونات الجديدة</p>

            <!-- رسالة نجاح -->
            <asp:Label ID="lblSuccess" runat="server" CssClass="msg-success" Visible="false" />

            <!-- قائمة الصالونات -->
            <asp:Repeater ID="rptPending" runat="server" 
                          OnItemCommand="rptPending_ItemCommand">
                <ItemTemplate>
                    <div class="salon-card">
                        <div class="salon-header">
                            <div>
                                <div class="salon-name"><%# Eval("SalonName") %></div>
                                <div class="salon-loc">📍 <%# Eval("Location") %></div>
                            </div>
                            <span class="pending-badge">⏳ بانتظار الموافقة</span>
                        </div>
                        
                        <div class="salon-desc"><%# Eval("Description") %></div>
                        
                        <div class="owner-info">
                            <strong>📋 صاحب الصالون:</strong> <%# Eval("OwnerName") %>
                            <div class="owner-info-row">
                                <span>📧 <%# Eval("OwnerEmail") %></span>
                                <span>📞 <%# Eval("OwnerPhone") %></span>
                            </div>
                        </div>
                        
                        <div class="actions">
                            <asp:Button runat="server" 
                                       Text="✗ رفض" 
                                       CssClass="btn-reject"
                                       CommandName="Reject"
                                       CommandArgument='<%# Eval("SalonID") %>'
                                       OnClientClick="return confirm('هل أنت متأكد من رفض هذا الصالون؟ سيتم حذفه نهائياً.');" />
                            <asp:Button runat="server" 
                                       Text="✓ موافقة" 
                                       CssClass="btn-approve"
                                       CommandName="Approve"
                                       CommandArgument='<%# Eval("SalonID") %>' />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <!-- حالة فاضية -->
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <div class="empty-icon">✅</div>
                    <div class="empty-title">ممتاز! لا يوجد صالونات بانتظار الموافقة</div>
                    <div class="empty-desc">جميع الصالونات تمت مراجعتها</div>
                </div>
            </asp:Panel>

        </div>

    </form>
</body>
</html>