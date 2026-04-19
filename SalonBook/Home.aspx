<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="SalonBook.Home" %>

<!DOCTYPE html>

<html dir="rtl" lang="ar">
<head runat="server">
  <meta charset="utf-8" />
  <title>الرئيسية — SalonBook</title>
  <link rel="stylesheet" href="Style.css" />
</head>
<body>

<!-- شريط التنقل -->
<nav class="navbar">
  <a href="Home.aspx" class="logo">✂ SALON</a>
  <div class="nav-links">
    <a href="Home.aspx">الرئيسية</a>
    <a href="Login.aspx">دخول</a>
    <a href="Register.aspx">حساب جديد</a>
  </div>
</nav>

<form id="form1" runat="server">

<!-- قسم الترحيب -->
<section class="hero">
  <div class="hero-kicker">نظام حجز المواعيد</div>
  <h1>اختر صالونك المفضل<br/>
    <span class="gold">واحجز موعدك الآن</span>
  </h1>
  <p>تصفح أفضل الصالونات في منطقتك واحجز بكل سهولة</p>
</section>

<!-- قائمة الصالونات -->
<section class="section">
  <h2>الصالونات المتاحة</h2>

  <div class="salon-grid">

    <div class="salon-card">
      <div class="salon-image">💈</div>
      <div class="salon-info">
        <div class="salon-name">The Royal Cut</div>
        <div class="salon-loc">الرياض — العليا</div>
        <div class="salon-meta">
          <span class="stars">★★★★★ 4.9</span>
          <span style="color:#D4A017;">● متاح</span>
        </div>
      </div>
    </div>

    <div class="salon-card">
      <div class="salon-image">✂</div>
      <div class="salon-info">
        <div class="salon-name">Classic Blades</div>
        <div class="salon-loc">الرياض — النزهة</div>
        <div class="salon-meta">
          <span class="stars">★★★★☆ 4.7</span>
          <span style="color:#D4A017;">● متاح</span>
        </div>
      </div>
    </div>

    <div class="salon-card">
      <div class="salon-image">🏪</div>
      <div class="salon-info">
        <div class="salon-name">Gold Studio</div>
        <div class="salon-loc">الرياض — الملقا</div>
        <div class="salon-meta">
          <span class="stars">★★★★★ 5.0</span>
          <span style="color:#D4A017;">● متاح</span>
        </div>
      </div>
    </div>

  </div>
</section>

</form>
</body>
</html>
