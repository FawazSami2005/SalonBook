<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="SalonBook.Register" %>


<!DOCTYPE html>
<html dir="rtl" lang="ar">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>حساب جديد — SalonBook</title>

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
        .menu-btn {
            display: none;
            background: none;
            border: none;
            color: #D4A85F;
            font-size: 22px;
            cursor: pointer;
        }
        .auth-wrapper {
            min-height: calc(100vh - 60px);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 30px 20px;
        }
        .auth-card {
            background: #fff;
            border: 1px solid #E8D5BA;
            border-radius: 14px;
            padding: 32px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 4px 20px rgba(62,42,26,0.08);
        }
        .auth-title {
            color: #3E2A1A;
            font-size: 26px;
            text-align: center;
            letter-spacing: 3px;
            margin-bottom: 6px;
            font-weight: 700;
        }
        .auth-sub {
            color: #7a6a4a;
            font-size: 13px;
            text-align: center;
            margin-bottom: 24px;
        }
        .field { margin-bottom: 14px; }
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
            padding: 11px 14px;
            border-radius: 8px;
            font-size: 14px;
            font-family: inherit;
        }
        .input:focus {
            outline: none;
            border-color: #D4A85F;
            background: #fff;
        }

        /* ============ اختيار الدور ============ */
        .role-group {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
            margin-bottom: 14px;
        }
        .role-card {
            border: 2px solid #E8D5BA;
            border-radius: 10px;
            padding: 14px 10px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
            background: #FAF4E2;
        }
        .role-card:hover {
            border-color: #D4A85F;
        }
        .role-card.selected {
            border-color: #D4A85F;
            background: #FFF4E0;
        }
        .role-card input[type="radio"] {
            display: none;
        }
        .role-icon {
            font-size: 26px;
            margin-bottom: 6px;
        }
        .role-title {
            font-size: 13px;
            font-weight: 600;
            color: #2a1f10;
            margin-bottom: 3px;
        }
        .role-desc {
            font-size: 10px;
            color: #7a6a4a;
            line-height: 1.4;
        }
        .role-card.selected .role-title {
            color: #D4A85F;
        }

        /* ============ قسم صاحب الصالون ============ */
        .salon-owner-section {
            background: #FFF8EC;
            border: 1px solid #E8D5BA;
            border-radius: 10px;
            padding: 16px;
            margin-bottom: 14px;
            display: none;
        }
        .salon-owner-section.show {
            display: block;
        }
        .section-label {
            font-size: 12px;
            font-weight: 600;
            color: #D4A85F;
            margin-bottom: 12px;
            letter-spacing: 1px;
        }

        .btn-gold {
            width: 100%;
            background: #D4A85F;
            color: #3E2A1A;
            border: none;
            padding: 12px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 8px;
        }
        .btn-gold:hover { background: #B8924E; }
        .msg-error {
            background: #FAE5E5;
            color: #B33A3A;
            padding: 10px 12px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 14px;
            display: block;
        }
        .val-err {
            color: #B33A3A;
            font-size: 11px;
            margin-top: 4px;
            display: block;
        }
        .auth-link {
            text-align: center;
            margin-top: 18px;
            font-size: 13px;
            color: #5a4a2e;
        }
        .gold-link {
            color: #D4A85F;
            text-decoration: none;
            font-weight: 600;
        }

        @media (max-width: 768px) {
            .navbar { padding: 0 16px; }
            .nav-links { display: none; }
            .menu-btn { display: block; }
            .auth-card { padding: 24px 20px; }
        }
    </style>
</head>
<body>

    <nav class="navbar">
        <a href="Home.aspx" class="logo">✂ SALON</a>
        <div class="nav-links">
            <a href="Home.aspx">الرئيسية</a>
            <a href="Login.aspx">دخول</a>
        </div>
        <button class="menu-btn">☰</button>
    </nav>

    <form id="form1" runat="server">
        <div class="auth-wrapper">
            <div class="auth-card">

                <h1 class="auth-title">✂ SALON</h1>
                <p class="auth-sub">إنشاء حساب جديد</p>

                <asp:Label ID="lblMsg" runat="server"
                    CssClass="msg-error" Visible="false" />

                <!-- الاسم -->
                <div class="field">
                    <label>الاسم الكامل</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="input"
                        placeholder="" />
                    <asp:RequiredFieldValidator ControlToValidate="txtFullName"
                        ErrorMessage="الاسم مطلوب" CssClass="val-err"
                        Display="Dynamic" runat="server" />
                </div>

             <!-- البريد -->
<div class="field">
    <label>البريد الإلكتروني</label>
    <asp:TextBox ID="txtEmail" runat="server" CssClass="input"
                 TextMode="Email" placeholder="example@email.com" />
    
    <asp:RequiredFieldValidator ControlToValidate="txtEmail"
        ErrorMessage="البريد مطلوب" CssClass="val-err"
        Display="Dynamic" runat="server" />
    
    <asp:RegularExpressionValidator ControlToValidate="txtEmail"
        ErrorMessage="صيغة البريد غير صحيحة"
        ValidationExpression="^[\w\.\-]+@[\w\-]+\.[\w\.\-]+$"
        CssClass="val-err" Display="Dynamic" runat="server" />
</div>

               <!-- الجوال -->
<div class="field">
    <label>رقم الجوال</label>
    <asp:TextBox ID="txtPhone" runat="server" CssClass="input"
                 placeholder="05XXXXXXXX" />
    
    <asp:RequiredFieldValidator ControlToValidate="txtPhone"
        ErrorMessage="رقم الجوال مطلوب" CssClass="val-err"
        Display="Dynamic" runat="server" />
    
    <asp:RegularExpressionValidator ControlToValidate="txtPhone"
        ErrorMessage="رقم الجوال يجب أن يبدأ بـ 05 ويتكون من 10 أرقام"
        ValidationExpression="^05[0-9]{8}$"
        CssClass="val-err" Display="Dynamic" runat="server" />
</div>

             <!-- كلمة المرور -->
<div class="field">
    <label>كلمة المرور</label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="input"
                 TextMode="Password" placeholder="6-16 حرف" />
    
    <asp:RequiredFieldValidator ControlToValidate="txtPassword"
        ErrorMessage="كلمة المرور مطلوبة" CssClass="val-err"
        Display="Dynamic" runat="server" />
    
    <asp:RegularExpressionValidator ControlToValidate="txtPassword"
        ErrorMessage="كلمة المرور يجب أن تكون بين 6 و 16 حرفاً"
        ValidationExpression="^.{6,16}$"
        CssClass="val-err" Display="Dynamic" runat="server" />
</div>

                <!-- ======= اختيار الدور ======= -->
                <div class="field">
                    <label>نوع الحساب</label>
                </div>

                <div class="role-group">

                    <!-- عميل -->
                    <label class="role-card selected" id="cardCustomer"
                           onclick="selectRole('Customer')">
                        <input type="radio" name="role" value="Customer" checked />
                        <div class="role-icon">👤</div>
                        <div class="role-title">عميل</div>
                        <div class="role-desc">احجز مواعيد في الصالونات</div>
                    </label>

                    <!-- صاحب صالون -->
                    <label class="role-card" id="cardOwner"
                           onclick="selectRole('Owner')">
                        <input type="radio" name="role" value="Owner" />
                        <div class="role-icon">✂</div>
                        <div class="role-title">صاحب صالون</div>
                        <div class="role-desc">أدر صالونك وخدماتك</div>
                    </label>

                </div>

                <!-- حقل مخفي للدور -->
                <asp:HiddenField ID="hdnRole" runat="server" Value="Customer" />

                <!-- ======= حقول صاحب الصالون ======= -->
                <div class="salon-owner-section" id="ownerSection">
                    <div class="section-label">📋 بيانات الصالون</div>

                    <div class="field">
                        <label>اسم الصالون</label>
                        <asp:TextBox ID="txtSalonName" runat="server" CssClass="input"
                            placeholder="The Royal Cut" />
                    </div>

                    <div class="field">
                        <label>الموقع / الحي</label>
                        <asp:TextBox ID="txtSalonLocation" runat="server" CssClass="input"
                            placeholder="الرياض — العليا" />
                    </div>

                    <div class="field">
                        <label>وصف الصالون</label>
                        <asp:TextBox ID="txtSalonDesc" runat="server" CssClass="input"
                            TextMode="MultiLine"
                            placeholder="وصف مختصر عن الصالون وخدماته..."
                            style="height:70px;resize:none;" />
                    </div>
                </div>

             <asp:Button ID="btnRegister" runat="server" 
            Text="إنشاء الحساب" 
            CssClass="btn-gold"
            OnClick="btnRegister_Click" />

            </div>
        </div>
    </form>

    <script>
        function selectRole(role) {
            var cardCustomer = document.getElementById('cardCustomer');
            var cardOwner = document.getElementById('cardOwner');
            var ownerSection = document.getElementById('ownerSection');
            var hdnRole = document.getElementById('<%= hdnRole.ClientID %>');

            if (role === 'Owner') {
                cardOwner.classList.add('selected');
                cardCustomer.classList.remove('selected');
                ownerSection.classList.add('show');
                hdnRole.value = 'Owner';
            } else {
                cardCustomer.classList.add('selected');
                cardOwner.classList.remove('selected');
                ownerSection.classList.remove('show');
                hdnRole.value = 'Customer';
            }
        }
    </script>

</body>
</html>