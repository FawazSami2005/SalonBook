# ✂ SalonBook

> A graduation project — a smart men's salon booking platform for the Saudi market.
> مشروع تخرج — منصة حجز ذكية لصالونات الرجال في السوق السعودي.

[![Live Demo](https://img.shields.io/badge/Live-salonbook.work-D4A85F?style=for-the-badge)](http://salonbook.work)
[![Tech](https://img.shields.io/badge/ASP.NET-Web%20Forms-512BD4?style=for-the-badge&logo=dotnet)](https://dotnet.microsoft.com/)
[![Database](https://img.shields.io/badge/SQL-Server-CC2927?style=for-the-badge&logo=microsoftsqlserver)](https://www.microsoft.com/en-us/sql-server)
[![Language](https://img.shields.io/badge/C%23-7.0-239120?style=for-the-badge&logo=csharp)](https://docs.microsoft.com/dotnet/csharp/)

---

## 🌐 Live Demo · العرض المباشر

**🔗 [http://salonbook.work](http://salonbook.work)**

> ⚠️ This is a graduation showcase. To explore the system, please register a new account. — *للاطلاع على النظام، يرجى إنشاء حساب جديد.*

---

## 📖 Overview · نظرة عامة

### English
**SalonBook** is a complete online booking platform for men's salons in Saudi Arabia. It connects three types of users — **Customers**, **Salon Owners**, and **Admins** — through a single, role-aware interface. Customers can browse certified salons, view available time slots, book and pay for services in seconds. Salon owners get a dedicated dashboard to manage their services and reservations. Admins approve new salons and oversee the entire platform.

The platform was built to solve real problems in traditional salon visits — long waiting times, unclear pricing, no-shows, and double-bookings — by replacing walk-in chaos with an organized digital reservation system.

### العربية
**سالون بوك** منصة إلكترونية متكاملة لحجز مواعيد الصالونات الرجالية في المملكة العربية السعودية. تربط ثلاث فئات من المستخدمين — **العملاء**، **أصحاب الصالونات**، و**المشرفين** — عبر واجهة واحدة تتغيّر حسب الصلاحيات. العميل يتصفح الصالونات المعتمدة، يشوف المواعيد المتاحة، يحجز ويدفع بضغطة زر. صاحب الصالون عنده لوحة تحكم خاصة لإدارة خدماته وحجوزاته. المشرف يعتمد الصالونات الجديدة ويشرف على المنصة كاملة.

تم بناء المنصة لحل مشاكل حقيقية في زيارة الصالونات التقليدية — كالانتظار الطويل، وعدم وضوح الأسعار، وعدم الحضور، وتداخل المواعيد — وذلك باستبدال الفوضى بنظام حجز رقمي منظم.

---

## ✨ Key Features · المميزات الرئيسية

### 🎯 Smart Booking System · نظام حجز ذكي
- ⏰ Time-slot management prevents late arrivals and overlapping bookings
- 📅 Holiday and special-day scheduling — customers' booking rights are preserved
- 🔄 Real-time availability updates as bookings are made

> نظام إدارة المواعيد يمنع التأخير وتداخل الحجوزات، ويأخذ في الاعتبار الأعياد والإجازات الرسمية للحفاظ على حقوق العميل.

### 👥 Three-Tier Role System · نظام صلاحيات ثلاثي
| Role | Capabilities |
|------|--------------|
| 👤 **Customer** | Browse salons · Book appointments · Pay online · Manage reservations |
| 💈 **Salon Owner** | Manage own services · View incoming reservations · Track revenue |
| 🛡️ **Admin** | Approve new salons · Manage users · System-wide oversight |

### 💳 Integrated Payment Flow · مسار دفع متكامل
- Reservation → Time selection → Service selection → Payment confirmation
- خطوات الحجز: اختيار الصالون ← اختيار الموعد ← اختيار الخدمة ← الدفع

### 🌍 Native Arabic RTL Interface · واجهة عربية أصيلة
- Full right-to-left layout designed for Arabic readers
- Brown and gold theme matching traditional barbershop aesthetics
- Mobile-responsive across all devices

---

## 🛠️ Tech Stack · التقنيات المستخدمة

**Backend**
- ASP.NET Web Forms (.NET Framework 4.7.2)
- C# 7.0
- ADO.NET with custom Data Access Layer (DAL)

**Frontend**
- HTML5 / CSS3 (custom styling, no framework dependency for layout)
- Bootstrap 3 (selectively used)
- JavaScript / jQuery

**Database**
- Microsoft SQL Server
- 7 normalized tables with foreign-key relationships

**DevOps & Hosting**
- Git & GitHub for version control
- SmarterASP.NET hosting (IIS, custom domain with SSL)

---

## 🏗️ Architecture · البنية المعمارية

```
SalonBook/
├── App_Code/              # Data Access Layer (DAL)
│   ├── DBHelper.cs        # Centralized DB connection
│   ├── UserDAL.cs
│   ├── SalonDAL.cs
│   ├── ServiceDAL.cs
│   ├── TimeSlotDAL.cs
│   ├── ReservationDAL.cs
│   └── PaymentDAL.cs
├── Admin/                 # Admin role pages
│   ├── Dashboard.aspx
│   └── ApproveSalons.aspx
├── Owner/                 # Salon Owner role pages
│   ├── Dashboard.aspx
│   ├── ManageServices.aspx
│   └── ManageReservations.aspx
├── Home.aspx              # Landing page
├── Login.aspx · Register.aspx
├── Services.aspx          # Browse services per salon
├── ChooseTime.aspx        # Pick a time slot
├── Reservation.aspx       # Customer reservations
├── Payment.aspx           # Payment confirmation
└── Web.config             # App configuration
```

### Database Schema · مخطط قاعدة البيانات
**7 Tables:** `Users` · `Salons` · `Services` · `TimeSlots` · `Reservations` · `Payments` · `Reviews`

---

## 📸 Screenshots · لقطات الشاشة

> Screenshots coming soon — feel free to visit the [live demo](http://salonbook.work).

<!-- 
TODO: Add screenshots
- Home page (homepage with salon cards)
- Login / Register
- Reservation flow
- Owner Dashboard
- Admin Dashboard
-->

---

## 🚀 Run Locally · التشغيل المحلي

### Prerequisites
- Visual Studio 2019 or later (with ASP.NET workload)
- SQL Server (any edition, including LocalDB)
- .NET Framework 4.7.2

### Steps
```bash
# 1. Clone the repository
git clone https://github.com/FawazSami2005/SalonBook

# 2. Open SalonBook.sln in Visual Studio

# 3. Restore the database
#    - Run Scripts/database.sql against your SQL Server instance

# 4. Update Web.config connection string
#    - Replace placeholders in <connectionStrings> with your DB info

# 5. Build & run
#    - Press F5 in Visual Studio (or Ctrl+F5 to skip debugger)
```

---

## 📚 Lessons Learned · المهارات المكتسبة

This project was a deep-dive beyond classroom material. Skills earned along the way:

- 🚀 **Production deployment** — configuring IIS via shared hosting (SmarterASP.NET), managing Mapped Paths, default documents, and SSL certificates
- 🔗 **Database integration** — connecting an ASP.NET application to a remote SQL Server, managing connection strings safely
- 🌳 **Real-world Git workflow** — branching, merging, resolving conflicts in a team setting
- 🤝 **Team collaboration** — coordinating 5 contributors via GitHub
- 🔧 **Problem-solving under pressure** — debugging deployment issues with little documentation

> أكبر تحديين واجهتهم: نشر المشروع على استضافة مشتركة (SmarterASP.NET) وربط قاعدة البيانات بالخادم — وكلاهما درّبني على حل مشاكل حقيقية ما تجي في المنهج الأكاديمي.

---

## 👥 Team · الفريق

This is a graduation project from the **Institute of Public Administration (معهد الإدارة العامة)** built by a team of 5 students over **1 month**.

> Lead developer & primary technical contributor: **Fawaz Sami Alshehri**

---

## 📬 Contact · للتواصل

**Fawaz Sami Alshehri** · فواز سامي الشهري

- 📧 Email: [fawazalshehri9777@gmail.com](mailto:fawazalshehri9777@gmail.com)
- 💼 LinkedIn: [fawaz-alshehri](https://www.linkedin.com/in/fawaz-alshehri-758a35323)
- 🐙 GitHub: [@FawazSami2005](https://github.com/FawazSami2005)
- 🌍 Live Project: [salonbook.work](http://salonbook.work)

---

## 📄 License

This project is for educational and showcase purposes — built as a graduation project.
هذا المشروع لأغراض تعليمية وعرض المهارات — بُني كمشروع تخرج.

---

<p align="center">
  Built with ☕ and a lot of debugging by <strong> Fawaz Sami Alshehri </strong> · 2026
</p>
