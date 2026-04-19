<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="SalonBook.Register" %>

<html dir="rtl" lang="ar">
<head runat="server">
  <meta charset="utf-8" />
  <title>حساب جديد — SalonBook</title>
  <link rel="stylesheet" href="Style.css" />
</head>
<body>

<nav class="navbar">
  <a href="Home.aspx" class="logo">✂ SALON</a>
  <div class="nav-links">
    <a href="Home.aspx">الرئيسية</a>
    <a href="Login.aspx">دخول</a>
  </div>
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
        <asp:TextBox ID="txtFullName" runat="server"
          CssClass="input" placeholder="" />
        <asp:RequiredFieldValidator
          ControlToValidate="txtFullName"
          ErrorMessage="الاسم مطلوب"
          CssClass="val-err" Display="Dynamic"
          runat="server" />
      </div>

      <!-- البريد -->
      <div class="field">
        <label>البريد الإلكتروني</label>
        <asp:TextBox ID="txtEmail" runat="server"
          CssClass="input" TextMode="Email"
          placeholder="example@email.com" />
        <asp:RequiredFieldValidator
          ControlToValidate="txtEmail"
          ErrorMessage="البريد مطلوب"
          CssClass="val-err" Display="Dynamic"
          runat="server" />
      </div>

      <!-- الجوال -->
      <div class="field">
        <label>رقم الجوال</label>
        <asp:TextBox ID="txtPhone" runat="server"
          CssClass="input" placeholder="05XXXXXXXX" />
        <asp:RequiredFieldValidator
          ControlToValidate="txtPhone"
          ErrorMessage="رقم الجوال مطلوب"
          CssClass="val-err" Display="Dynamic"
          runat="server" />
      </div>

      <!-- كلمة المرور -->
      <div class="field">
        <label>كلمة المرور</label>
        <asp:TextBox ID="txtPassword" runat="server"
          CssClass="input" TextMode="Password"
          placeholder="••••••••" />
        <asp:RequiredFieldValidator
          ControlToValidate="txtPassword"
          ErrorMessage="كلمة المرور مطلوبة"
          CssClass="val-err" Display="Dynamic"
          runat="server" />
      </div>

      <!-- زر التسجيل -->
      <asp:Button ID="btnRegister" runat="server"
        Text="إنشاء الحساب" CssClass="btn-gold" />

      <p class="auth-link">
        لديك حساب بالفعل؟
        <a href="Login.aspx" class="gold-link">دخول</a>
      </p>

    </div>
  </div>
</form>
</body>
</html>