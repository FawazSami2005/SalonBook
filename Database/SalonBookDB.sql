-- =====================================================
-- SalonBook Database
-- Schema + Sample Data
-- =====================================================
-- ملاحظة لـ SmarterASP.NET:
-- لا تشغّل CREATE DATABASE — هم ينشئون قاعدة البيانات لك.
-- شغّل من سطر "Drop tables" وما بعده فقط.
-- =====================================================

-- حذف الجداول لو موجودة (بترتيب عكسي للـ Foreign Keys)
IF OBJECT_ID('Reviews', 'U') IS NOT NULL DROP TABLE Reviews;
IF OBJECT_ID('Payments', 'U') IS NOT NULL DROP TABLE Payments;
IF OBJECT_ID('Reservations', 'U') IS NOT NULL DROP TABLE Reservations;
IF OBJECT_ID('TimeSlots', 'U') IS NOT NULL DROP TABLE TimeSlots;
IF OBJECT_ID('Services', 'U') IS NOT NULL DROP TABLE Services;
IF OBJECT_ID('Salons', 'U') IS NOT NULL DROP TABLE Salons;
IF OBJECT_ID('Users', 'U') IS NOT NULL DROP TABLE Users;
GO

-- ========== Users ==========
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone NVARCHAR(20) NOT NULL,
    Password NVARCHAR(100) NOT NULL,
    Role NVARCHAR(20) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- ========== Salons ==========
CREATE TABLE Salons (
    SalonID INT IDENTITY(1,1) PRIMARY KEY,
    OwnerID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    SalonName NVARCHAR(100) NOT NULL,
    Location NVARCHAR(200) NOT NULL,
    Description NVARCHAR(500),
    ImagePath NVARCHAR(200),
    IsApproved BIT NOT NULL DEFAULT 0,
    Rating DECIMAL(3,1) DEFAULT 0,
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- ========== Services ==========
CREATE TABLE Services (
    ServiceID INT IDENTITY(1,1) PRIMARY KEY,
    SalonID INT NOT NULL FOREIGN KEY REFERENCES Salons(SalonID),
    ServiceName NVARCHAR(100) NOT NULL,
    Description NVARCHAR(500),
    Price DECIMAL(10,2) NOT NULL,
    Duration INT NOT NULL
);

-- ========== TimeSlots ==========
CREATE TABLE TimeSlots (
    SlotID INT IDENTITY(1,1) PRIMARY KEY,
    SalonID INT NOT NULL FOREIGN KEY REFERENCES Salons(SalonID),
    SlotDate DATE NOT NULL,
    SlotTime TIME NOT NULL,
    IsBooked BIT NOT NULL DEFAULT 0
);

-- ========== Reservations ==========
CREATE TABLE Reservations (
    ReservationID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    SalonID INT NOT NULL FOREIGN KEY REFERENCES Salons(SalonID),
    ServiceID INT NOT NULL FOREIGN KEY REFERENCES Services(ServiceID),
    SlotID INT NOT NULL FOREIGN KEY REFERENCES TimeSlots(SlotID),
    TotalPrice DECIMAL(10,2) NOT NULL,
    Status NVARCHAR(20) NOT NULL DEFAULT 'Pending',
    CreatedAt DATETIME DEFAULT GETDATE()
);

-- ========== Payments ==========
CREATE TABLE Payments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    ReservationID INT NOT NULL FOREIGN KEY REFERENCES Reservations(ReservationID),
    PaymentMethod NVARCHAR(20) NOT NULL,
    PaymentStatus NVARCHAR(20) NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentDate DATETIME DEFAULT GETDATE()
);

-- ========== Reviews ==========
CREATE TABLE Reviews (
    ReviewID INT IDENTITY(1,1) PRIMARY KEY,
    SalonID INT NOT NULL FOREIGN KEY REFERENCES Salons(SalonID),
    UserID INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 5),
    Comment NVARCHAR(500),
    CreatedAt DATETIME DEFAULT GETDATE()
);
GO

-- =====================================================
-- بيانات تجريبية
-- =====================================================

-- Users
INSERT INTO Users (FullName, Email, Phone, Password, Role) VALUES
(N'Admin', N'admin@salon.com', N'0500000000', N'admin123', N'Admin'),
(N'سعد القحطاني', N'saad@salon.com', N'0501111111', N'123456', N'Owner'),
(N'خالد الزهراني', N'khaled@salon.com', N'0502222222', N'123456', N'Owner'),
(N'فهد العتيبي', N'fahad@salon.com', N'0503333333', N'123456', N'Owner'),
(N'محمد الشمري', N'mohammed@user.com', N'0504444444', N'123456', N'Customer'),
(N'عبدالله الدوسري', N'abdullah@user.com', N'0505555555', N'123456', N'Customer');

-- Salons (3 موافق عليهم + 1 بانتظار الموافقة) — كلها صالونات رجالية
INSERT INTO Salons (OwnerID, SalonName, Location, Description, ImagePath, IsApproved, Rating) VALUES
(2, N'أناقة سعودية', N'الرياض - حي العليا', N'صالون رجالي كلاسيكي بأحدث الأدوات والتقنيات.', N'images/salon1.png', 1, 4.8),
(3, N'ترف للحلاقة', N'جدة - شارع التحلية', N'صقر نجد - صالون رجالي كلاسيكي.', N'images/salon2.png', 1, 4.6),
(4, N'صالون قصة رجل', N'الدمام - الكورنيش', N'صالون رجالي حديث بأسعار مناسبة.', N'images/salon3.png', 1, 4.5),
(4, N'صالون التميز', N'الخبر - الراكة', N'فرع جديد بانتظار اعتماد الإدارة.', N'images/salon1.png', 0, 0);

-- Services لكل صالون — كلها خدمات رجالية
-- Salon 1 (ServiceID 1-4)
INSERT INTO Services (SalonID, ServiceName, Description, Price, Duration) VALUES
(1, N'قص شعر كلاسيكي', N'قص شعر تقليدي حسب الطلب', 50.00, 30),
(1, N'حلاقة لحية', N'تشذيب وحلاقة كاملة للحية', 30.00, 20),
(1, N'صبغة شعر', N'صبغة شعر بمواد عالية الجودة', 150.00, 60),
(1, N'بكج VIP', N'قص + حلاقة + غسيل + ماسك', 200.00, 90);

-- Salon 2 (ServiceID 5-8)
INSERT INTO Services (SalonID, ServiceName, Description, Price, Duration) VALUES
(2, N'قص شعر عصري', N'قص بأحدث الموديلات للرجال', 70.00, 30),
(2, N'حمام مغربي', N'حمام عناية كامل', 100.00, 60),
(2, N'تنعيم لحية', N'تنعيم وعناية باللحية', 50.00, 30),
(2, N'ماسك للوجه', N'ماسك تنظيف وترطيب', 80.00, 30);

-- Salon 3 (ServiceID 9-11)
INSERT INTO Services (SalonID, ServiceName, Description, Price, Duration) VALUES
(3, N'قص شعر', N'قص شعر احترافي', 60.00, 30),
(3, N'حلاقة لحية', N'حلاقة وتشذيب اللحية', 40.00, 20),
(3, N'حناء للحية', N'صبغ اللحية بالحناء الطبيعية', 70.00, 30);

-- TimeSlots — لكل صالون موافق عليه: 5 أيام × 9 أوقات
DECLARE @salonId INT = 1;
DECLARE @maxSalon INT = 3;
DECLARE @day INT;
DECLARE @times TABLE(t TIME);
INSERT INTO @times VALUES ('09:00'),('10:00'),('11:00'),('12:00'),('13:00'),('14:00'),('15:00'),('16:00'),('17:00');

WHILE @salonId <= @maxSalon
BEGIN
    SET @day = 1;
    WHILE @day <= 5
    BEGIN
        INSERT INTO TimeSlots (SalonID, SlotDate, SlotTime, IsBooked)
        SELECT @salonId, CAST(DATEADD(DAY, @day, GETDATE()) AS DATE), t, 0 FROM @times;
        SET @day = @day + 1;
    END
    SET @salonId = @salonId + 1;
END
GO

-- حجوزات تجريبية
UPDATE TimeSlots SET IsBooked = 1 WHERE SlotID IN (1, 2, 46);

INSERT INTO Reservations (UserID, SalonID, ServiceID, SlotID, TotalPrice, Status) VALUES
(5, 1, 1, 1, 50.00, 'Confirmed'),
(5, 1, 4, 2, 200.00, 'Pending'),
(6, 2, 5, 46, 800.00, 'Confirmed');

-- مدفوعات
INSERT INTO Payments (ReservationID, PaymentMethod, PaymentStatus, Amount) VALUES
(1, 'Card', 'Paid', 50.00),
(2, 'Cash', 'Unpaid', 200.00),
(3, 'Card', 'Paid', 800.00);

-- تقييمات
INSERT INTO Reviews (SalonID, UserID, Rating, Comment) VALUES
(1, 5, 5, N'خدمة ممتازة وأسعار مناسبة'),
(2, 6, 5, N'أفضل صالون رجالي في جدة');

GO

PRINT '✓ Database created successfully';
PRINT '';
PRINT 'بيانات الدخول التجريبية:';
PRINT '  Admin    : admin@salon.com / admin123';
PRINT '  Owner    : saad@salon.com / 123456';
PRINT '  Customer : mohammed@user.com / 123456';
