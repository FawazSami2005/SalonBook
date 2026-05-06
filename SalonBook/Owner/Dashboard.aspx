<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="SalonBook.Owner.Dashboard" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>لوحة التحكم — صاحب الصالون</title>

    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        html, body { margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Tahoma, Arial;
            background: #F5EDE0;
            color: #2a1f10;
            direction: rtl;
        }

        /* ====== Navbar ====== */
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
        .nav-links a {
            color: #E8D9C0;
            text-decoration: none;
            margin: 0 12px;
            font-size: 14px;
        }
        .nav-links a:hover, .nav-links a.active { color: #D4A85F; }
        .user-info { color: #E8D9C0; font-size: 13px; }
        .logout-link {
            color: #D4A85F !important;
            background: none;
            border: none;
            cursor: pointer;
            font-size: 13px;
            text-decoration: none;
        }

        /* ====== Container ====== */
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

        /* ====== كرت الصالون ====== */
        .salon-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 14px;
        }
        .salon-info h2 {
            font-size: 22px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 8px;
        }
        .salon-loc {
            font-size: 14px;
            color: #7a6a4a;
            margin-bottom: 12px;
        }
        .salon-desc {
            font-size: 13px;
            color: #5a4a2e;
            line-height: 1.7;
        }
        .salon-actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
            align-items: flex-end;
        }
        .approval-badge {
            padding: 7px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }
        .approval-badge.approved {
            background: #D4E8DA;
            color: #2d7a3f;
        }
        .approval-badge.pending {
            background: #F0E2B8;
            color: #8B6F1F;
        }
        .btn-delete {
            background: #B33A3A;
            color: #fff;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            white-space: nowrap;
        }
        .btn-delete:hover { background: #8F2E2E; }

        /* ====== البطاقات السريعة ====== */
        .quick-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 14px;
        }
        .action-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 24px;
            text-decoration: none;
            color: inherit;
            display: block;
            transition: all 0.2s;
        }
        .action-card:hover {
            border-color: #D4A85F;
            transform: translateY(-3px);
            box-shadow: 0 6px 20px rgba(62,42,26,0.1);
        }
        .action-icon {
            font-size: 36px;
            margin-bottom: 10px;
        }
        .action-title {
            font-size: 16px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 6px;
        }
        .action-desc {
            font-size: 13px;
            color: #7a6a4a;
            line-height: 1.5;
        }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .container { padding: 20px 16px; }
            .quick-grid { grid-template-columns: 1fr; }
            .salon-card { flex-direction: column; gap: 12px; }
            .salon-actions { flex-direction: row; align-items: center; width: 100%; justify-content: space-between; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <!-- ============ Navbar ============ -->
        <nav class="navbar">
            <div class="user-info">
                <asp:Label ID="lblUserName" runat="server" 
                          Style="color:#D4A85F;font-weight:600;" /> |
                <asp:LinkButton ID="btnLogout" runat="server" Text="خروج" 
                               OnClick="btnLogout_Click" CssClass="logout-link" />
            </div>
            <div class="nav-links">
                <a href="Dashboard.aspx" class="active">لوحة التحكم</a>
                <a href="ManageServices.aspx">الخدمات</a>
                <a href="ManageReservations.aspx">الحجوزات</a>
            </div>
            <a href="Dashboard.aspx" class="logo">✂ SALON</a>
        </nav>

        <!-- ============ المحتوى ============ -->
        <div class="container">

            <h1 class="page-title">لوحة التحكم</h1>
            <p class="page-sub">إدارة صالونك وخدماتك ومواعيدك</p>

            <!-- معلومات الصالون -->
            <div class="salon-card">
                <div class="salon-info">
                    <h2><asp:Label ID="lblSalonName" runat="server" Text="—" /></h2>
                    <div class="salon-loc">📍 <asp:Label ID="lblSalonLoc" runat="server" Text="—" /></div>
                    <div class="salon-desc"><asp:Label ID="lblSalonDesc" runat="server" Text="—" /></div>
                </div>

                <div class="salon-actions">
                    <asp:Label ID="lblApproval" runat="server" 
                              CssClass="approval-badge approved" Text="—" />
                    <asp:Button ID="btnDeleteSalon" runat="server" 
                               Text="🗑 حذف الصالون"
                               CssClass="btn-delete"
                               OnClick="btnDeleteSalon_Click"
                               OnClientClick="return confirm('⚠ تحذير!\n\nسيتم حذف صالونك مع كل البيانات:\n• كل الخدمات\n• كل الحجوزات\n• كل المواعيد\n• حسابك\n\nهل أنت متأكد؟ هذا الإجراء لا يمكن التراجع عنه.');" />
                </div>
            </div>

            <!-- الإجراءات السريعة -->
            <div class="quick-grid">
                <a href="ManageServices.aspx" class="action-card">
                    <div class="action-icon">✂</div>
                    <div class="action-title">إدارة الخدمات</div>
                    <div class="action-desc">إضافة وحذف خدمات الصالون والتحكم بالأسعار</div>
                </a>
                <a href="ManageReservations.aspx" class="action-card">
                    <div class="action-icon">📋</div>
                    <div class="action-title">الحجوزات</div>
                    <div class="action-desc">عرض ومتابعة حجوزات العملاء وإدارتها</div>
                </a>
            </div>

        </div>

    </form>
</body>
</html>