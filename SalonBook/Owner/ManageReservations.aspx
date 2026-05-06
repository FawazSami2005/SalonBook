<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageReservations.aspx.cs" Inherits="SalonBook.Owner.ManageReservations" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>إدارة الحجوزات</title>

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

        .msg-success {
            background: #D4E8DA;
            color: #2d7a3f;
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
            display: block;
        }

        .filters {
            display: flex;
            gap: 8px;
            margin-bottom: 18px;
            flex-wrap: wrap;
        }
        .filter-btn {
            background: #fff;
            border: 1px solid #E8D5BA;
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 13px;
            color: #5a4a2e;
            cursor: pointer;
            text-decoration: none;
        }
        .filter-btn:hover, .filter-btn.active {
            background: #D4A85F;
            border-color: #D4A85F;
            color: #3E2A1A;
            font-weight: 600;
        }

        .reservation-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 18px;
            margin-bottom: 12px;
        }
        .res-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid #F5EDE0;
        }
        .res-id {
            font-size: 11px;
            color: #9a8a6a;
            margin-bottom: 4px;
        }
        .customer-name {
            font-size: 16px;
            font-weight: 700;
            color: #3E2A1A;
            margin-bottom: 4px;
        }
        .customer-phone {
            font-size: 12px;
            color: #7a6a4a;
        }

        .res-details {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 14px;
            margin-bottom: 14px;
        }
        .detail-item .label {
            font-size: 11px;
            color: #9a8a6a;
            margin-bottom: 3px;
        }
        .detail-item .value {
            font-size: 13px;
            font-weight: 600;
            color: #3E2A1A;
        }
        .price-value { color: #D4A85F !important; }

        .badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
        }
        .badge-confirmed { background: #D4E8DA; color: #2d7a3f; }
        .badge-pending   { background: #F0E2B8; color: #8B6F1F; }
        .badge-cancelled { background: #FAE5E5; color: #B33A3A; }

        .res-actions {
            display: flex;
            gap: 8px;
            justify-content: flex-end;
            padding-top: 12px;
            border-top: 1px solid #F5EDE0;
        }
        .btn-confirm {
            background: #2d7a3f;
            color: #fff;
            border: none;
            padding: 7px 14px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-confirm:hover { background: #245F32; }
        .btn-cancel {
            background: #FAE5E5;
            color: #B33A3A;
            border: none;
            padding: 7px 14px;
            border-radius: 6px;
            font-size: 12px;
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

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .container { padding: 20px 16px; }
            .res-details { grid-template-columns: repeat(2, 1fr); }
            .res-header { flex-direction: column; gap: 10px; }
            .res-actions { flex-direction: column; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <nav class="navbar">
            <a href="Dashboard.aspx" class="logo">✂ SALON</a>
            <div class="nav-links">
                <a href="Dashboard.aspx">لوحة التحكم</a>
                <a href="ManageServices.aspx">الخدمات</a>
                <a href="ManageReservations.aspx" class="active">الحجوزات</a>
            </div>
            <div>
                <asp:LinkButton ID="btnLogout" runat="server" Text="خروج" 
                               OnClick="btnLogout_Click" CssClass="logout-link" />
            </div>
        </nav>

        <div class="container">

            <h1 class="page-title">إدارة الحجوزات</h1>
            <p class="page-sub">عرض وإدارة كل حجوزات صالونك</p>

            <asp:Label ID="lblSuccess" runat="server" CssClass="msg-success" Visible="false" />

            <!-- الفلاتر -->
            <div class="filters">
                <asp:LinkButton ID="btnAll" runat="server" 
                               Text="الكل" CssClass="filter-btn active"
                               OnClick="btnAll_Click" />
                <asp:LinkButton ID="btnConfirmed" runat="server" 
                               Text="✓ مؤكد" CssClass="filter-btn"
                               OnClick="btnConfirmed_Click" />
                <asp:LinkButton ID="btnPending" runat="server" 
                               Text="⏳ قيد الانتظار" CssClass="filter-btn"
                               OnClick="btnPending_Click" />
                <asp:LinkButton ID="btnCancelled" runat="server" 
                               Text="✕ ملغي" CssClass="filter-btn"
                               OnClick="btnCancelled_Click" />
            </div>

            <!-- قائمة الحجوزات -->
            <asp:Repeater ID="rptReservations" runat="server" 
                          OnItemCommand="rptReservations_ItemCommand">
                <ItemTemplate>
                    <div class="reservation-card">
                        <div class="res-header">
                            <div>
                                <div class="res-id">#<%# Eval("ReservationID") %></div>
                                <div class="customer-name">👤 <%# Eval("CustomerName") %></div>
                                <div class="customer-phone">📞 <%# Eval("CustomerPhone") %></div>
                            </div>
                            <span class='<%# GetStatusClass(Eval("Status")) %>'>
                                <%# GetStatusText(Eval("Status")) %>
                            </span>
                        </div>

                        <div class="res-details">
                            <div class="detail-item">
                                <div class="label">الخدمة</div>
                                <div class="value"><%# Eval("ServiceName") %></div>
                            </div>
                            <div class="detail-item">
                                <div class="label">التاريخ</div>
                                <div class="value"><%# FormatDate(Eval("SlotDate")) %></div>
                            </div>
                            <div class="detail-item">
                                <div class="label">الوقت</div>
                                <div class="value"><%# FormatTime(Eval("SlotTime")) %></div>
                            </div>
                            <div class="detail-item">
                                <div class="label">السعر</div>
                                <div class="value price-value"><%# Eval("TotalPrice", "{0:F2}") %> ر.س</div>
                            </div>
                        </div>

                        <asp:Panel runat="server" 
                                  Visible='<%# Eval("Status").ToString() != "Cancelled" %>' 
                                  CssClass="res-actions">
                            <asp:Button runat="server" 
                                       Text="✕ إلغاء" 
                                       CssClass="btn-cancel"
                                       CommandName="CancelOwner"
                                       CommandArgument='<%# Eval("ReservationID") %>'
                                       OnClientClick="return confirm('هل تريد إلغاء هذا الحجز؟');" />
                            <asp:Button runat="server" 
                                       Text="✓ تأكيد" 
                                       CssClass="btn-confirm"
                                       CommandName="ConfirmOwner"
                                       CommandArgument='<%# Eval("ReservationID") %>'
                                       Visible='<%# Eval("Status").ToString() == "Pending" %>' />
                        </asp:Panel>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <!-- حالة فاضية -->
            <asp:Panel ID="pnlEmpty" runat="server" Visible="false">
                <div class="empty-state">
                    <div class="empty-icon">📋</div>
                    <div class="empty-title">لا توجد حجوزات حالياً</div>
                </div>
            </asp:Panel>

            <asp:HiddenField ID="hdnFilter" runat="server" Value="All" />

        </div>

    </form>
</body>
</html>