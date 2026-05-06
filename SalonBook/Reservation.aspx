<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reservation.aspx.cs" Inherits="SalonBook.Reservation" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>مواعيدي — SalonBook</title>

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
            font-size: 24px;
            font-weight: 700;
            color: #3E2A1A;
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

        .msg-success {
            background: #D4E8DA;
            color: #2d7a3f;
            padding: 14px 16px;
            border-radius: 10px;
            font-size: 14px;
            margin-bottom: 18px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .msg-success .icon {
            background: #2d7a3f;
            color: #fff;
            width: 28px;
            height: 28px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
            flex-shrink: 0;
        }
        .msg-info {
            background: #D4E8DA;
            color: #2d7a3f;
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
            font-weight: 500;
            display: block;
        }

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
            flex: 1;
        }
        .appt-icon {
            width: 50px;
            height: 50px;
            background: #FAF4E2;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            flex-shrink: 0;
        }
        .appt-info { flex: 1; }
        .appt-salon {
            font-size: 15px;
            font-weight: 700;
            margin-bottom: 4px;
            color: #2a1f10;
        }
        .appt-service {
            font-size: 13px;
            color: #5a4a2e;
            margin-bottom: 3px;
        }
        .appt-datetime {
            font-size: 12px;
            color: #7a6a4a;
            margin-bottom: 2px;
        }
        .appt-price {
            font-size: 12px;
            color: #D4A85F;
            font-weight: 600;
        }
        .appt-right {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 8px;
        }

        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
        }
        .badge-confirmed { background: #D4E8DA; color: #2d7a3f; }
        .badge-pending   { background: #F0E2B8; color: #8B6F1F; }
        .badge-cancelled { background: #FAE5E5; color: #B33A3A; }

        .btn-cancel {
            background: #FAE5E5;
            color: #B33A3A;
            border: none;
            padding: 6px 14px;
            border-radius: 6px;
            font-size: 11px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-cancel:hover { background: #F5C5C5; }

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
            margin-bottom: 18px;
        }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .section { padding: 20px 16px; }
            .appt-row { flex-direction: column; align-items: flex-start; gap: 12px; }
            .appt-right { flex-direction: row; align-items: center; width: 100%; justify-content: space-between; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <nav class="navbar">
            <a href="Home.aspx" class="logo">✂ SALON</a>
            <div class="nav-links">
                <a href="Home.aspx">الرئيسية</a>
                <a href="Reservation.aspx" class="active">مواعيدي</a>
            </div>
            <div class="user-info">
                <asp:Label ID="lblUserName" runat="server" Style="color:#D4A85F;font-weight:600;" /> |
                <asp:LinkButton ID="btnLogout" runat="server" Text="خروج" 
                               OnClick="btnLogout_Click" CssClass="logout-link" />
            </div>
        </nav>

        <section class="section">

            <!-- رسالة نجاح الحجز -->
            <asp:Panel ID="pnlSuccess" runat="server" Visible="false">
                <div class="msg-success">
                    <div class="icon">✓</div>
                    <div>
                        <strong>تم تأكيد حجزك بنجاح!</strong>
                        <div style="font-size:12px;margin-top:2px;">يمكنك متابعة موعدك من القائمة أدناه</div>
                    </div>
                </div>
            </asp:Panel>

            <!-- رسالة الإلغاء -->
            <asp:Label ID="lblCancelMsg" runat="server" CssClass="msg-info" Visible="false" />

            <div class="header-row">
                <h1 class="page-title">مواعيدي</h1>
                <a href="Home.aspx" class="btn-gold">+ حجز جديد</a>
            </div>

            <!-- قائمة المواعيد -->
            <asp:Repeater ID="rptReservations" runat="server" 
                          OnItemCommand="rptReservations_ItemCommand">
                <ItemTemplate>
                    <div class="appt-row">
                        <div class="appt-left">
                            <div class="appt-icon">💈</div>
                            <div class="appt-info">
                                <div class="appt-salon"><%# Eval("SalonName") %></div>
                                <div class="appt-service"><%# Eval("ServiceName") %></div>
                                <div class="appt-datetime">
                                    📅 <%# FormatDate(Eval("SlotDate")) %> • 🕐 <%# FormatTime(Eval("SlotTime")) %>
                                </div>
                                <div class="appt-price"><%# Eval("TotalPrice", "{0:F2}") %> ر.س</div>
                            </div>
                        </div>
                        <div class="appt-right">
                            <span class='<%# GetStatusClass(Eval("Status")) %>'>
                                <%# GetStatusText(Eval("Status")) %>
                            </span>
                            <asp:Button runat="server" 
                                       Text="✕ إلغاء" 
                                       CssClass="btn-cancel"
                                       CommandName="CancelRes"
                                       CommandArgument='<%# Eval("ReservationID") %>'
                                       Visible='<%# Eval("Status").ToString() != "Cancelled" %>'
                                       OnClientClick="return confirm('هل تريد إلغاء هذا الحجز؟');" />
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <!-- حالة فاضية -->
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <div class="empty-icon">📅</div>
                    <div class="empty-title">لا توجد مواعيد بعد</div>
                    <div class="empty-desc">احجز موعدك الأول وابدأ الاستفادة من خدماتنا</div>
                    <a href="Home.aspx" class="btn-gold">تصفح الصالونات</a>
                </div>
            </asp:Panel>

        </section>

    </form>
</body>
</html>