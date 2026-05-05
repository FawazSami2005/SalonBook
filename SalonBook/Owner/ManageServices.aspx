<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageServices.aspx.cs" Inherits="SalonBook.Owner.ManageServices" %>

<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>إدارة الخدمات — صاحب الصالون</title>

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
            max-width: 1000px;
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
            font-weight: 500;
            display: block;
        }
        .msg-error {
            background: #FAE5E5;
            color: #B33A3A;
            padding: 12px 14px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 16px;
            font-weight: 500;
            display: block;
        }

        .add-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 24px;
        }
        .card-title {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 16px;
            color: #3E2A1A;
        }
        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-bottom: 12px;
        }
        .field { margin-bottom: 12px; }
        .field label {
            display: block;
            font-size: 12px;
            color: #5a4a2e;
            margin-bottom: 6px;
            font-weight: 500;
        }
        .input {
            width: 100%;
            background: #FAF4E2;
            border: 1px solid #E8D5BA;
            color: #2a1f10;
            padding: 10px 12px;
            border-radius: 8px;
            font-size: 13px;
            font-family: inherit;
        }
        .input:focus {
            outline: none;
            border-color: #D4A85F;
            background: #fff;
        }
        .val-err {
            color: #B33A3A;
            font-size: 11px;
            margin-top: 4px;
            display: block;
        }

        .btn-gold {
            background: #D4A85F;
            color: #3E2A1A;
            border: none;
            padding: 10px 24px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-gold:hover { background: #B8924E; }

        .btn-delete {
            background: #FAE5E5;
            color: #B33A3A;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-delete:hover { background: #F5C5C5; }

        .services-list {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 12px;
            padding: 24px;
        }

        .services-table {
            width: 100%;
            border-collapse: collapse;
        }
        .services-table th {
            text-align: right;
            padding: 10px 12px;
            background: #FAF4E2;
            font-size: 12px;
            color: #5a4a2e;
            font-weight: 600;
            border-bottom: 1px solid #E8D5BA;
        }
        .services-table td {
            padding: 12px;
            font-size: 13px;
            border-bottom: 1px solid #F5EDE0;
        }
        .price { color: #D4A85F; font-weight: 700; }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .container { padding: 20px 16px; }
            .form-grid { grid-template-columns: 1fr; }
            .services-table th:nth-child(2),
            .services-table td:nth-child(2) { display: none; }
        }
    </style>
</head>
<body>

    <form id="form1" runat="server">

        <nav class="navbar">
            <a href="Dashboard.aspx" class="logo">✂ SALON</a>
            <div class="nav-links">
                <a href="Dashboard.aspx">لوحة التحكم</a>
                <a href="ManageServices.aspx" class="active">الخدمات</a>
            </div>
            <div class="user-info">
                <asp:LinkButton ID="btnLogout" runat="server" 
                               Text="خروج" 
                               OnClick="btnLogout_Click"
                               CssClass="logout-link" />
            </div>
        </nav>

        <div class="container">

            <h1 class="page-title">إدارة الخدمات</h1>
            <p class="page-sub">إضافة وحذف خدمات صالونك</p>

            <asp:Label ID="lblSuccess" runat="server" CssClass="msg-success" Visible="false" />
            <asp:Label ID="lblError"   runat="server" CssClass="msg-error"   Visible="false" />

            <div class="add-card">
                <div class="card-title">➕ إضافة خدمة جديدة</div>

                <div class="form-grid">
                    <div class="field">
                        <label>اسم الخدمة</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="input"
                                     placeholder="قص الشعر" />
                        <asp:RequiredFieldValidator ControlToValidate="txtName"
                            ValidationGroup="AddService"
                            ErrorMessage="اسم الخدمة مطلوب" CssClass="val-err"
                            Display="Dynamic" runat="server" />
                    </div>

                    <div class="field">
                        <label>السعر (ر.س)</label>
                        <asp:TextBox ID="txtPrice" runat="server" CssClass="input"
                                     TextMode="Number" placeholder="50" />
                        <asp:RequiredFieldValidator ControlToValidate="txtPrice"
                            ValidationGroup="AddService"
                            ErrorMessage="السعر مطلوب" CssClass="val-err"
                            Display="Dynamic" runat="server" />
                    </div>
                </div>

                <div class="form-grid">
                    <div class="field">
                        <label>المدة (دقيقة)</label>
                        <asp:TextBox ID="txtDuration" runat="server" CssClass="input"
                                     TextMode="Number" placeholder="30" />
                        <asp:RequiredFieldValidator ControlToValidate="txtDuration"
                            ValidationGroup="AddService"
                            ErrorMessage="المدة مطلوبة" CssClass="val-err"
                            Display="Dynamic" runat="server" />
                    </div>

                    <div class="field">
                        <label>الوصف (اختياري)</label>
                        <asp:TextBox ID="txtDesc" runat="server" CssClass="input"
                                     placeholder="وصف مختصر للخدمة" />
                    </div>
                </div>

                <asp:Button ID="btnAdd" runat="server" 
                           Text="إضافة الخدمة" 
                           CssClass="btn-gold"
                           ValidationGroup="AddService"
                           OnClick="btnAdd_Click" />
            </div>

            <div class="services-list">
                <div class="card-title">📋 الخدمات الحالية</div>

                <asp:GridView ID="gvServices" runat="server"
                              AutoGenerateColumns="false"
                              CssClass="services-table"
                              GridLines="None"
                              DataKeyNames="ServiceID"
                              OnRowCommand="gvServices_RowCommand"
                              EmptyDataText="لا توجد خدمات بعد. أضف خدمتك الأولى!">
                    <Columns>
                        <asp:BoundField DataField="ServiceName" HeaderText="الخدمة" />
                        <asp:BoundField DataField="Description" HeaderText="الوصف" />
                        <asp:TemplateField HeaderText="السعر">
                            <ItemTemplate>
                                <span class="price"><%# Eval("Price", "{0:F2}") %> ر.س</span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="المدة">
                            <ItemTemplate>
                                <%# Eval("Duration") %> د
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="إجراء">
                            <ItemTemplate>
                                <asp:Button runat="server" 
                                           Text="حذف" 
                                           CssClass="btn-delete"
                                           CommandName="DeleteService"
                                           CommandArgument='<%# Eval("ServiceID") %>'
                                           OnClientClick="return confirm('هل أنت متأكد من حذف هذه الخدمة؟');" />
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>

        </div>

    </form>
</body>
</html>