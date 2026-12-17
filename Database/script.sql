USE [master]
GO
/****** Объект:  Database [ShoeCenter]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
CREATE DATABASE [ShoeCenter]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'ShoeCenter', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\ShoeCenter.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'ShoeCenter_log', FILENAME = N'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\ShoeCenter_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [ShoeCenter] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [ShoeCenter].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [ShoeCenter] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [ShoeCenter] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [ShoeCenter] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [ShoeCenter] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [ShoeCenter] SET ARITHABORT OFF 
GO
ALTER DATABASE [ShoeCenter] SET AUTO_CLOSE ON 
GO
ALTER DATABASE [ShoeCenter] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [ShoeCenter] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [ShoeCenter] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [ShoeCenter] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [ShoeCenter] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [ShoeCenter] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [ShoeCenter] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [ShoeCenter] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [ShoeCenter] SET  ENABLE_BROKER 
GO
ALTER DATABASE [ShoeCenter] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [ShoeCenter] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [ShoeCenter] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [ShoeCenter] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [ShoeCenter] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [ShoeCenter] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [ShoeCenter] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [ShoeCenter] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [ShoeCenter] SET  MULTI_USER 
GO
ALTER DATABASE [ShoeCenter] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [ShoeCenter] SET DB_CHAINING OFF 
GO
ALTER DATABASE [ShoeCenter] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [ShoeCenter] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [ShoeCenter] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [ShoeCenter] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [ShoeCenter] SET QUERY_STORE = ON
GO
ALTER DATABASE [ShoeCenter] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [ShoeCenter]
GO
/****** Объект:  Table [dbo].[Category]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Category](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Category] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[CustomerOrder]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[CustomerOrder](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[OrderDate] [date] NOT NULL,
	[UserId] [int] NOT NULL,
 CONSTRAINT [PK_CustomerOrder] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Manufacturer]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Manufacturer](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Manufacturer] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Orders]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Orders](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[CustomerOrderId] [int] NOT NULL,
	[ProductItemId] [int] NOT NULL,
	Amount [int] NOT NULL,
	[UnitPrice] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Orders] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Product]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Product](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[CategoryId] [int] NOT NULL,
	[SubcategoryId] [int] NOT NULL,
	[ManufacturerId] [int] NOT NULL,
	[Name] [nvarchar](200) NOT NULL,
	[Image] [nvarchar](100) NULL,
	[Composition] [nvarchar](500) NULL,
	[Description] [nvarchar](1000) NULL,
	[Price] [decimal](10, 2) NOT NULL,
 CONSTRAINT [PK_Product] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[ProductItem]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ProductItem](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ProductId] [int] NOT NULL,
	[ShoeSizeId] [int] NOT NULL,
	[Amount] [int] NOT NULL,
 CONSTRAINT [PK_ProductItem] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Role]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Role](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](50) NOT NULL,
 CONSTRAINT [PK_UserRole] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[ShoeSize]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ShoeSize](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Size] [decimal](4, 1) NOT NULL,
 CONSTRAINT [PK_ShoeSize] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[Subcategory]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Subcategory](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Name] [nvarchar](100) NOT NULL,
 CONSTRAINT [PK_Subcategory] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Объект:  Table [dbo].[User]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[User](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[Login] [nvarchar](50) NOT NULL,
	[Surname] [nvarchar](50) NOT NULL,
	[FirstName] [nvarchar](50) NOT NULL,
	[Patronymic] [nvarchar](50) NULL,
	[RoleId] [int] NOT NULL,
 CONSTRAINT [PK_User] PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
SET IDENTITY_INSERT [dbo].[Category] ON 

INSERT [dbo].[Category] ([Id], [Name]) VALUES (1, N'Детская обувь')
INSERT [dbo].[Category] ([Id], [Name]) VALUES (2, N'Женская обувь')
INSERT [dbo].[Category] ([Id], [Name]) VALUES (3, N'Мужская обувь')
SET IDENTITY_INSERT [dbo].[Category] OFF
GO
SET IDENTITY_INSERT [dbo].[CustomerOrder] ON 

INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (1, CAST(N'2026-04-02' AS Date), 3)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (2, CAST(N'2026-04-05' AS Date), 17)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (3, CAST(N'2026-04-08' AS Date), 7)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (4, CAST(N'2026-04-12' AS Date), 15)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (5, CAST(N'2026-04-18' AS Date), 12)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (6, CAST(N'2026-04-22' AS Date), 9)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (7, CAST(N'2026-04-25' AS Date), 14)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (8, CAST(N'2026-04-28' AS Date), 20)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (9, CAST(N'2026-05-05' AS Date), 5)
INSERT [dbo].[CustomerOrder] ([Id], [OrderDate], [UserId]) VALUES (10, CAST(N'2026-05-08' AS Date), 17)
SET IDENTITY_INSERT [dbo].[CustomerOrder] OFF
GO
SET IDENTITY_INSERT [dbo].[Manufacturer] ON 

INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (15, N'Азимут')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (10, N'Барбари')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (16, N'Берестов')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (6, N'Весна')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (7, N'Здоровый шаг')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (8, N'Карапуз')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (13, N'Кожевенные традиции')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (3, N'Лапушка')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (9, N'Маленький франт')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (1, N'Малыш-Спорт')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (14, N'Модный силуэт')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (5, N'Северята')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (12, N'Стиль и комфорт')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (11, N'Твой комфорт')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (4, N'Тёплые ножки')
INSERT [dbo].[Manufacturer] ([Id], [Name]) VALUES (2, N'Топ-Топ')
SET IDENTITY_INSERT [dbo].[Manufacturer] OFF
GO
SET IDENTITY_INSERT [dbo].[Orders] ON 

INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (1, 1, 1, 1, CAST(2190.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (2, 1, 20, 1, CAST(2790.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (3, 2, 30, 1, CAST(25000.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (4, 2, 39, 1, CAST(7500.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (5, 3, 34, 1, CAST(17000.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (6, 3, 57, 1, CAST(8565.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (7, 3, 65, 1, CAST(7795.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (8, 4, 50, 1, CAST(7757.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (9, 4, 48, 1, CAST(12340.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (10, 4, 44, 1, CAST(7130.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (11, 4, 62, 1, CAST(8765.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (12, 4, 32, 1, CAST(15000.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (13, 5, 77, 1, CAST(9567.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (14, 5, 87, 1, CAST(21500.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (15, 5, 73, 1, CAST(7890.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (16, 6, 80, 1, CAST(24569.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (17, 6, 89, 1, CAST(14567.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (18, 6, 91, 1, CAST(15670.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (19, 7, 16, 1, CAST(4290.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (20, 7, 2, 2, CAST(2190.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (21, 7, 24, 1, CAST(1690.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (22, 8, 86, 1, CAST(25625.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (23, 8, 75, 3, CAST(7890.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (24, 8, 70, 2, CAST(6550.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (25, 9, 7, 1, CAST(2490.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (26, 9, 14, 2, CAST(3190.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (27, 10, 53, 1, CAST(7550.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (28, 10, 43, 1, CAST(7130.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (29, 10, 46, 1, CAST(12340.00 AS Decimal(10, 2)))
INSERT [dbo].[Orders] ([Id], [CustomerOrderId], [ProductItemId], Amount, [UnitPrice]) VALUES (30, 10, 61, 2, CAST(8765.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[Orders] OFF
GO
SET IDENTITY_INSERT [dbo].[Product] ON 

INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (1, 1, 1, 1, N'Кроссовки детские «Звёздочка» экокожа', N'IMG_KS_195217.png', N'Верх — экокожа (полиуретан на хлопковой основе), подкладка — хлопок 100%, подошва — ПВХ', N'Кроссовки детские «Звёздочка» экокожа. Производитель: ООО «Малыш-Спорт», г. Смоленск', CAST(2190.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (2, 1, 1, 2, N'Кроссовки детские «Гонщик» экокожа', N'IMG_KS_195213.png', N'Верх — экокожа (микрофибра), подкладка — текстиль сетчатый (полиэстер), подошва — термопластичная резина (ТЭП)', N'Кроссовки детские «Гонщик» экокожа. Производитель: Фабрика «Топ-Топ», г. Киров', CAST(2490.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (3, 1, 1, 3, N'Кроссовки детские «Радуга» экокожа перфорированная', N'IMG_KS_195222.png', N'Верх — экокожа перфорированная, вставки — нейлон, стелька — ортопедическая с латексной подушкой, подошва — ЭВА', N'Кроссовки детские «Радуга» экокожа перфорированная. Производитель: ИП Смирнова Л.В. (бренд «Лапушка»), г. Вологда', CAST(1990.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (4, 1, 2, 4, N'Сапожки детские «Снежинка» зимние на меху', N'IMG_KB_185501.png', N'Верх — экокожа морозостойкая, утеплитель — искусственный мех (акрил 70%, полиэстер 30%), подкладка — флис, подошва — термоэластопласт (ТЭП)', N'Сапожки детские «Снежинка» зимние на меху. Производитель: ООО «Тёплые ножки», г. Новосибирск', CAST(3490.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (5, 1, 2, 5, N'Сапожки детские «Медвежонок» демисезонные непромокаемые', N'IMG_KB_164816.png', N'Верх — плащёвая ткань с водоотталкивающей пропиткой (полиэстер 100%), отделка — экокожа, подкладка — микрофибра, мембрана — AirTex, подошва — резина', N'Сапожки детские «Медвежонок» демисезонные непромокаемые. Производитель: Компания «Северята», г. Архангельск', CAST(3190.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (6, 1, 2, 6, N'Сапожки детские «Принцесса» кожаные', N'IMG_KB_164811.png', N'Верх — натуральная кожа (КРС), подкладка — шерсть натуральная (70%), байка (30%), стелька — войлочная, подошва — полиуретан', N'Сапожки детские «Принцесса» кожаные. Производитель: Мастерская «Весна», г. Тула', CAST(4290.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (7, 1, 3, 7, N'Сандалии детские «Пчёлка» ортопедические летние', N'IMG_KSd_195207.png', N'Верх — нубук натуральный, подкладка — кожа растительного дубления, стелька — анатомическая с супинатором (латекс + пробка), подошва — каучук', N'Сандалии детские «Пчёлка» ортопедические летние. Производитель: ООО «Здоровый шаг», г. Воронеж', CAST(2790.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (8, 1, 3, 8, N'Сандалии детские «Морячок» текстильные с фиксатором', N'IMG_KSd_185508.png', N'Верх — джинсовая ткань (хлопок 100%), окантовка — искусственная кожа, подкладка — хлопок, подошва — ЭВА лёгкая', N'Сандалии детские «Морячок» текстильные с фиксатором. Производитель: ИП Кузнецов А.Д. (бренд «Карапуз»), г. Краснодар', CAST(1690.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (9, 1, 4, 9, N'Туфли детские «Бантик» лаковые праздничные', N'IMG_KSho_185512.png', N'Верх — искусственная лаковая кожа (ПВХ), носок усиленный — термопластичный полиуретан, подкладка — кожа искусственная дышащая, стелька — анатомическая с амортизацией, подошва — полиуретан', N'Туфли детские «Бантик» лаковые праздничные. Производитель: Дом обуви «Маленький франт», г. Москва', CAST(2390.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (10, 2, 2, 10, N'Сапоги зимние натуральная кожа', N'IMG_WB_170905.png', N'Верх — натуральная кожа, подкладка — евромех, натуральный мех, текстильный утеплитель, подошва — резина', N'Сапоги женские зимние, нескользящая, устойчивая подошва, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск', CAST(25000.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (11, 2, 2, 10, N'Сапоги осенние натуральная кожа', N'IMG_WB_170859.png', N'Верх — натуральная кожа, подкладка — текстильный утеплитель, стелька — текстиль, подошва — ТПР', N'Сапоги женские демисезонные из высококачественной натуральной кожи. Производитель: Дом обуви «Барбари», г. Новороссийск', CAST(15000.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (12, 2, 2, 11, N'Сапоги трубы демисезонные замшевые', N'IMG_WB_170906.png', N'Верх — натуральная замша, утепленные, тракторная подошва, стелька — байка, подошва — резина', N'Сапоги женские демисезонные замшевые. Производитель: ОАО «Твой комфорт», г. Ярославль', CAST(17000.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (13, 2, 3, 12, N'Босоножки «Песчаный берег» коричневые', N'IMG_WSd_174332.png', N'Верх — 100% козья кожа, подкладка — 100% кожа; подошва: 100% кожа', N'Коричневая кожаная модель с открытым носком, боковой пряжкой и закрытым каблуком. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', CAST(7500.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (14, 2, 3, 13, N'Женские босоножки «Черный кофе» со скульптурным каблуком', N'IMG_WSd_185156.png', N'Верх — кожа собственного производств, подкладка — кожа; подошва: резина', N'Открытый носок и ремешок со сборной пряжкой, низкий каблук и резиновая подошва гарантируют комфорт. Производитель: ЗАО «Кожевенные традиции», г. Вятка', CAST(5600.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (15, 2, 3, 14, N'Босоножки женские «Летний бриз»', N'IMG_WSd_185551.png', N'Верх — натуральная кожа, подкладка — натуральная кожа, подошва — кожа', N'Босоножки женские кожаные белые, регулируемый ремешок, закрытый каблук и кожаная подошва. Производитель: ООО «Модный силуэт», г. Кострома', CAST(7130.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (16, 2, 4, 14, N'Демисезонные туфли натуральная кожа', N'IMG_WSho_174409.png', N'Верх — натуральная овечья кожа, подкладка и стелька — натуральная овечья кожа, подошва — резина', N'Комфортные лаконичные лодочки, классический дизайна с современными акцентами. Производитель: ООО «Модный силуэт», г. Кострома', CAST(12340.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (17, 2, 4, 13, N'Туфли женские натуральная кожа с металлическими вставками', N'IMG_WSho_185202.png', N'Верх — натуральная телячьей кожа, металлическая пряжка, подкладка и стелька— натуральная овечья кожа, подошва — резина', N'Стильные туфли для весеннего и летнего сезона. Производитель: ЗАО «Кожевенные традиции», г. Вятка', CAST(7757.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (18, 2, 4, 12, N'Туфли классические лодочки натуральная кожа', N'IMG_WSho_185545.png', N'Верх — натуральная кожа, подкладка и стелька — натуральная кожа, подошва — тунит', N'Модель из натуральной кожи, классический острый носок и изящная шпилька. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', CAST(7550.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (19, 2, 1, 2, N'Кроссовки белые с оранжевым и красным', N'IMG_WS_174110.png', N'Верх — 70% кожа, 30% текстиль, подкладка — текстиль, подошва — резина', N'Многослойный верх из кожи и текстиля. Производитель: Фабрика «Топ-Топ», г. Киров', CAST(9450.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (20, 2, 1, 2, N'Кроссовки летние кожаные', N'IMG_WS_185528.png', N'Верх — 87% кожа, 11% текстиль, 2% синтетика; подкладка: 100% текстиль; подошва: резина, пластик', N'Уверенность на каждом шагу. Материал обеспечивает долговечность и комфорт при носке. Производитель: Фабрика «Топ-Топ», г. Киров', CAST(8565.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (21, 2, 1, 12, N'Кроссовки кожаные', N'IMG_WS_185535.png', N'Верх — натуральная кожа, подкладка — кожа, подошва — полиуретан', N'Кроссовки женские из натуральной кожи. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', CAST(8765.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (22, 2, 1, 12, N'Кроссовки «Стиль и комфорт»', N'IMG_WS_185538.png', N'Верх — 70% кожа, 20% полиамид, 10% полиуретан; подкладка — текстиль, подошва — ТПУ', N'Кроссовки женские из натуральной кожи и синтетических материалов, сетчатые вставки. Производитель: ИП «Стиль и комфорт», г. Санкт-Петербург', CAST(7795.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (23, 3, 1, 15, N'Кроссовки для бега «Драйв»', N'IMG_MS_185531.png', N'Верх — сетка, подкладка — текстиль, подошва — резина', N'Сочетание стиля, комфорта и современных технологий. Производитель: Фабрика «Азимут», г. Санкт-Петербург', CAST(6550.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (24, 3, 1, 15, N'Кроссовки «Азимут Бег»', N'IMG_MS_185532.png', N'Верх — 6% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', N'Универсальный выбор для повседневного использования. Производитель: Фабрика «Азимут», г. Санкт-Петербург', CAST(7890.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (25, 3, 1, 2, N'Кроссовки', N'IMG_MS_185533.png', N'Верх — 56% кожа, 29% текстиль, 15% полимерные материалы; подкладка — 100% текстиль; подошва — полимерные материалы, резина', N'Кроссовки для мужчин, идеальное сочетание стиля и комфорта. Производитель: Фабрика «Топ-Топ», г. Киров', CAST(9567.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (26, 3, 4, 10, N'Черные туфли в классическом стиле — база для деловых образов', N'IMG_MSho_190514.png', N'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — резина', N'Модель выполнена из натуральной кожи, на резиновой подошве. Производитель: Дом обуви «Барбари», г. Новороссийск', CAST(24569.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (27, 3, 4, 16, N'Туфли мужские светлые классика демисезонные', N'IMG_MSho_190518.png', N'Верх — натуральная кожа, подкладка — текстиль, стелька — натуральная кожа, подошва — ТЭП', N'Туфли на низком каблуке кожаные', CAST(10155.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (28, 3, 4, 16, N'Туфли из натуральной кожи', N'IMG_MSho_191612.png', N'Верх — натуральная кожа, подкладка — натуральная кожа, стелька — натуральная кожа, подошва — резина', N'Модель выполнена из натуральной кожи, на резиновой подошве, поддеживает классический и деловой стиль образов. Производитель: Дом обуви «Берестов», г. Москва', CAST(25625.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (29, 3, 5, 10, N'Ботинки мужские демисезонные', N'IMG_MB_174349.png', N'Верх — натуральная кожа, подкладка — текстиль, подошва — искусственный материал', N'Ботинки из натуральной кожи темно-коричневого и черного цвета на шнурках. Производитель: Дом обуви «Берестов», г. Москва', CAST(21500.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (30, 3, 5, 13, N'Ботинки черные из натуральной кожи', N'IMG_MB_191200.png', N'Верх — натуральная кожа, подкладка — ворсин, стелька — ворсин, подошва — тунит', N'Ботинки представляют баланс традиций и современности. Выполнены из натуральной кожи насыщенного черного цвета. Производитель: ЗАО «Кожевенные традиции», г. Вятка', CAST(14567.00 AS Decimal(10, 2)))
INSERT [dbo].[Product] ([Id], [CategoryId], [SubcategoryId], [ManufacturerId], [Name], [Image], [Composition], [Description], [Price]) VALUES (31, 3, 5, 10, N'Ботинки зимние классические', N'IMG_MB_191205.png', N'Верх — натуральная кожа, подкладка — натуральный мех, стелька — натуральный мех, подошва — ТЭП', N'Выбор на каждый день — натуральная кожа, натуральный мех. Производитель: Дом обуви «Барбари», г. Новороссийск', CAST(15670.00 AS Decimal(10, 2)))
SET IDENTITY_INSERT [dbo].[Product] OFF
GO
SET IDENTITY_INSERT [dbo].[ProductItem] ON 

INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (1, 1, 3, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (2, 1, 4, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (3, 1, 5, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (4, 1, 6, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (5, 1, 7, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (6, 1, 8, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (7, 2, 16, 2)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (8, 2, 17, 2)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (9, 3, 2, 30)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (10, 3, 3, 30)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (11, 4, 2, 15)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (12, 4, 3, 15)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (13, 5, 4, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (14, 5, 5, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (15, 5, 6, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (16, 6, 1, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (17, 6, 2, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (18, 6, 3, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (19, 7, 4, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (20, 7, 5, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (21, 7, 6, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (22, 7, 7, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (23, 8, 10, 7)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (24, 8, 11, 7)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (25, 8, 12, 7)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (26, 8, 13, 7)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (27, 9, 1, 7)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (28, 9, 2, 7)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (29, 9, 3, 7)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (30, 10, 19, 12)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (31, 10, 21, 12)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (32, 11, 25, 2)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (33, 11, 27, 2)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (34, 12, 21, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (35, 12, 25, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (36, 12, 27, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (37, 13, 19, 10)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (38, 13, 21, 10)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (39, 13, 23, 10)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (40, 13, 25, 10)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (41, 13, 27, 10)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (42, 14, 18, 3)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (43, 15, 21, 23)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (44, 15, 25, 23)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (45, 15, 27, 23)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (46, 16, 19, 25)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (47, 16, 21, 25)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (48, 16, 23, 25)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (49, 17, 19, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (50, 17, 23, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (51, 17, 25, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (52, 17, 27, 4)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (53, 18, 18, 9)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (54, 18, 23, 9)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (55, 19, 18, 2)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (56, 19, 19, 2)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (57, 20, 21, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (58, 20, 22, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (59, 20, 23, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (60, 20, 24, 5)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (61, 21, 18, 16)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (62, 21, 19, 16)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (63, 21, 23, 16)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (64, 21, 25, 16)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (65, 22, 18, 3)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (66, 22, 23, 3)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (67, 23, 30, 18)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (68, 23, 31, 18)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (69, 23, 32, 18)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (70, 23, 33, 18)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (71, 24, 23, 50)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (72, 24, 24, 50)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (73, 24, 25, 50)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (74, 24, 26, 50)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (75, 24, 27, 50)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (76, 24, 29, 50)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (77, 25, 29, 3)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (78, 25, 31, 3)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (79, 25, 34, 3)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (80, 26, 27, 23)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (81, 26, 29, 23)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (82, 26, 33, 23)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (83, 27, 31, 15)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (84, 27, 33, 15)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (85, 27, 34, 15)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (86, 28, 34, 3)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (87, 29, 29, 1)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (88, 29, 31, 1)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (89, 30, 31, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (90, 30, 33, 20)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (91, 31, 29, 30)
INSERT [dbo].[ProductItem] ([Id], [ProductId], [ShoeSizeId], [Amount]) VALUES (92, 31, 31, 30)
SET IDENTITY_INSERT [dbo].[ProductItem] OFF
GO
SET IDENTITY_INSERT [dbo].[Role] ON 

INSERT [dbo].[Role] ([Id], [Name]) VALUES (3, N'Авторизованный пользователь')
INSERT [dbo].[Role] ([Id], [Name]) VALUES (1, N'Администратор')
INSERT [dbo].[Role] ([Id], [Name]) VALUES (2, N'Менеджер')
INSERT [dbo].[Role] ([Id], [Name]) VALUES (4, N'Неавторизованный пользователь')
SET IDENTITY_INSERT [dbo].[Role] OFF
GO
SET IDENTITY_INSERT [dbo].[ShoeSize] ON 

INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (1, CAST(18.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (2, CAST(19.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (3, CAST(20.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (4, CAST(21.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (5, CAST(22.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (6, CAST(23.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (7, CAST(24.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (8, CAST(25.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (9, CAST(26.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (10, CAST(27.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (11, CAST(28.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (12, CAST(29.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (13, CAST(30.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (14, CAST(31.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (15, CAST(32.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (16, CAST(33.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (17, CAST(34.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (18, CAST(35.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (19, CAST(36.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (20, CAST(36.5 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (21, CAST(37.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (22, CAST(37.5 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (23, CAST(38.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (24, CAST(38.5 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (25, CAST(39.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (26, CAST(39.5 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (27, CAST(40.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (28, CAST(40.5 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (29, CAST(41.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (30, CAST(41.5 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (31, CAST(42.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (32, CAST(42.5 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (33, CAST(43.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (34, CAST(44.0 AS Decimal(4, 1)))
INSERT [dbo].[ShoeSize] ([Id], [Size]) VALUES (35, CAST(45.0 AS Decimal(4, 1)))
SET IDENTITY_INSERT [dbo].[ShoeSize] OFF
GO
SET IDENTITY_INSERT [dbo].[Subcategory] ON 

INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (3, N'Босоножки')
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (5, N'Ботинки')
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (1, N'Кроссовки')
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (2, N'Сапоги')
INSERT [dbo].[Subcategory] ([Id], [Name]) VALUES (4, N'Туфли')
SET IDENTITY_INSERT [dbo].[Subcategory] OFF
GO
SET IDENTITY_INSERT [dbo].[User] ON 

INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (1, N'isivanov', N'Иванов', N'Иван', N'Сергеевич', 1)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (2, N'papetrov', N'Петров', N'Пётр', N'Алексеевич', 2)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (3, N'asidorova', N'Сидорова', N'Анна', N'Дмитриевна', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (4, N'ekuznetsova', N'Кузнецова', N'Екатерина', N'Андреевна', 2)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (5, N'dsmirnov', N'Смирнов', N'Дмитрий', N'Владимирович', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (6, N'apopov', N'Попов', N'Алексей', N'Николаевич', 1)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (7, N'ovasileva', N'Васильева', N'Ольга', N'Игоревна', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (8, N'psokolov', N'Соколов', N'Павел', N'Викторович', 2)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (9, N'tmikhailova', N'Михайлова', N'Татьяна', N'Юрьевна', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (10, N'nnovikova', N'Новикова', N'Наталья', N'Сергеевна', 2)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (11, N'afedorov', N'Фёдоров', N'Андрей', N'Максимович', 1)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (12, N'smorozov', N'Морозов', N'Сергей', N'Павлович', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (13, N'jvolkova', N'Волкова', N'Юлия', N'Александровна', 2)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (14, N'aalekseev', N'Алексеев', N'Артём', N'Евгеньевич', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (15, N'ilebedeva', N'Лебедева', N'Ирина', N'Владимировна', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (16, N'negorov', N'Егоров', N'Никита', N'Денисович', 2)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (17, N'epavlova', N'Павлова', N'Елена', N'Петровна', 3)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (18, N'rkozlov', N'Козлов', N'Роман', N'Олегович', 1)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (19, N'vstepanova', N'Степанова', N'Виктория', N'Романовна', 2)
INSERT [dbo].[User] ([Id], [Login], [Surname], [FirstName], [Patronymic], [RoleId]) VALUES (20, N'vnikolaev', N'Николаев', N'Владимир', N'Иванович', 3)
SET IDENTITY_INSERT [dbo].[User] OFF
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Category_Name]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[Category] ADD  CONSTRAINT [UQ_Category_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Manufacturer_Name]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[Manufacturer] ADD  CONSTRAINT [UQ_Manufacturer_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Объект:  Index [UQ_Orders_CustomerOrder_ProductItem]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[Orders] ADD  CONSTRAINT [UQ_Orders_CustomerOrder_ProductItem] UNIQUE NONCLUSTERED 
(
	[CustomerOrderId] ASC,
	[ProductItemId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Product_Name_Manufacturer]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[Product] ADD  CONSTRAINT [UQ_Product_Name_Manufacturer] UNIQUE NONCLUSTERED 
(
	[Name] ASC,
	[ManufacturerId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Объект:  Index [UQ_ProductItem_Product_Size]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[ProductItem] ADD  CONSTRAINT [UQ_ProductItem_Product_Size] UNIQUE NONCLUSTERED 
(
	[ProductId] ASC,
	[ShoeSizeId] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_UserRole_Name]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[Role] ADD  CONSTRAINT [UQ_UserRole_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
/****** Объект:  Index [UQ_ShoeSize_Size]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[ShoeSize] ADD  CONSTRAINT [UQ_ShoeSize_Size] UNIQUE NONCLUSTERED 
(
	[Size] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_Subcategory_Name]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[Subcategory] ADD  CONSTRAINT [UQ_Subcategory_Name] UNIQUE NONCLUSTERED 
(
	[Name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Объект:  Index [UQ_User_Login]    Дата создания скрипта: 12/16/2026 8:35:10 PM ******/ 
ALTER TABLE [dbo].[User] ADD  CONSTRAINT [UQ_User_Login] UNIQUE NONCLUSTERED 
(
	[Login] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
GO
ALTER TABLE [dbo].[CustomerOrder]  WITH CHECK ADD  CONSTRAINT [FK_CustomerOrder_User] FOREIGN KEY([UserId])
REFERENCES [dbo].[User] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[CustomerOrder] CHECK CONSTRAINT [FK_CustomerOrder_User]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_CustomerOrder] FOREIGN KEY([CustomerOrderId])
REFERENCES [dbo].[CustomerOrder] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_CustomerOrder]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [FK_Orders_ProductItem] FOREIGN KEY([ProductItemId])
REFERENCES [dbo].[ProductItem] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [FK_Orders_ProductItem]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Category] FOREIGN KEY([CategoryId])
REFERENCES [dbo].[Category] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Category]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Manufacturer] FOREIGN KEY([ManufacturerId])
REFERENCES [dbo].[Manufacturer] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Manufacturer]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [FK_Product_Subcategory] FOREIGN KEY([SubcategoryId])
REFERENCES [dbo].[Subcategory] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [FK_Product_Subcategory]
GO
ALTER TABLE [dbo].[ProductItem]  WITH CHECK ADD  CONSTRAINT [FK_ProductItem_Product] FOREIGN KEY([ProductId])
REFERENCES [dbo].[Product] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[ProductItem] CHECK CONSTRAINT [FK_ProductItem_Product]
GO
ALTER TABLE [dbo].[ProductItem]  WITH CHECK ADD  CONSTRAINT [FK_ProductItem_ShoeSize] FOREIGN KEY([ShoeSizeId])
REFERENCES [dbo].[ShoeSize] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[ProductItem] CHECK CONSTRAINT [FK_ProductItem_ShoeSize]
GO
ALTER TABLE [dbo].[User]  WITH CHECK ADD  CONSTRAINT [FK_User_Role] FOREIGN KEY([RoleId])
REFERENCES [dbo].[Role] ([Id])
ON UPDATE CASCADE
GO
ALTER TABLE [dbo].[User] CHECK CONSTRAINT [FK_User_Role]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [CK_Orders_Quantity] CHECK  (([Quantity]>(0)))
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [CK_Orders_Quantity]
GO
ALTER TABLE [dbo].[Orders]  WITH CHECK ADD  CONSTRAINT [CK_Orders_UnitPrice] CHECK  (([UnitPrice]>=(0)))
GO
ALTER TABLE [dbo].[Orders] CHECK CONSTRAINT [CK_Orders_UnitPrice]
GO
ALTER TABLE [dbo].[Product]  WITH CHECK ADD  CONSTRAINT [CK_Product_Price] CHECK  (([Price]>=(0)))
GO
ALTER TABLE [dbo].[Product] CHECK CONSTRAINT [CK_Product_Price]
GO
ALTER TABLE [dbo].[ProductItem]  WITH CHECK ADD  CONSTRAINT [CK_ProductItem_Quantity] CHECK  (([Amount]>=(0)))
GO
ALTER TABLE [dbo].[ProductItem] CHECK CONSTRAINT [CK_ProductItem_Quantity]
GO
USE [master]
GO
ALTER DATABASE [ShoeCenter] SET  READ_WRITE 
GO
