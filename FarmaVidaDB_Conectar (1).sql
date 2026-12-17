/* FarmaVida - SQL Server 2022 / SQL Server Express
   Ejecutar en SSMS conectado como Windows Authentication a localhost\SQLEXPRESS.
   Si ya existe FarmaVidaDB, conserva sus datos y solo crea/actualiza objetos faltantes. */
USE [master];
GO
IF DB_ID(N'FarmaVidaDB') IS NULL CREATE DATABASE [FarmaVidaDB];
GO
IF NOT EXISTS (SELECT 1 FROM sys.sql_logins WHERE name=N'farmavida_app')
    CREATE LOGIN [farmavida_app] WITH PASSWORD=N'FarmaVida#2026_DB', CHECK_POLICY=ON, CHECK_EXPIRATION=OFF;
ELSE
    ALTER LOGIN [farmavida_app] WITH PASSWORD=N'FarmaVida#2026_DB', CHECK_POLICY=ON, CHECK_EXPIRATION=OFF;
GO
USE [FarmaVidaDB];
GO
IF USER_ID(N'farmavida_app') IS NULL CREATE USER [farmavida_app] FOR LOGIN [farmavida_app];
IF NOT EXISTS (
    SELECT 1 FROM sys.database_role_members drm
    JOIN sys.database_principals rolep ON rolep.principal_id=drm.role_principal_id
    JOIN sys.database_principals userp ON userp.principal_id=drm.member_principal_id
    WHERE rolep.name=N'db_datareader' AND userp.name=N'farmavida_app'
) ALTER ROLE [db_datareader] ADD MEMBER [farmavida_app];

IF NOT EXISTS (
    SELECT 1 FROM sys.database_role_members drm
    JOIN sys.database_principals rolep ON rolep.principal_id=drm.role_principal_id
    JOIN sys.database_principals userp ON userp.principal_id=drm.member_principal_id
    WHERE rolep.name=N'db_datawriter' AND userp.name=N'farmavida_app'
) ALTER ROLE [db_datawriter] ADD MEMBER [farmavida_app];
GO
IF OBJECT_ID(N'dbo.Usuario',N'U') IS NULL
CREATE TABLE dbo.Usuario(
 codigo NVARCHAR(20) NOT NULL PRIMARY KEY,
 nombre NVARCHAR(120) NOT NULL,
 usuario NVARCHAR(60) NOT NULL UNIQUE,
 clave NVARCHAR(200) NOT NULL,
 rol NVARCHAR(30) NOT NULL,
 activo BIT NOT NULL CONSTRAINT DF_Usuario_activo DEFAULT(1)
);
GO
IF OBJECT_ID(N'dbo.Medicamento',N'U') IS NULL
CREATE TABLE dbo.Medicamento(
 codigo NVARCHAR(20) NOT NULL PRIMARY KEY,
 nombre NVARCHAR(150) NOT NULL,
 categoria NVARCHAR(100) NOT NULL,
 precio DECIMAL(12,2) NOT NULL CHECK(precio>=0),
 stock INT NOT NULL CHECK(stock>=0),
 activo BIT NOT NULL CONSTRAINT DF_Medicamento_activo DEFAULT(1)
);
GO
IF OBJECT_ID(N'dbo.Venta',N'U') IS NULL
CREATE TABLE dbo.Venta(
 numero INT NOT NULL PRIMARY KEY,
 fecha NVARCHAR(40) NOT NULL,
 empleado NVARCHAR(120) NOT NULL,
 cliente NVARCHAR(150) NOT NULL,
 dni_cliente NVARCHAR(20) NULL,
 total DECIMAL(12,2) NOT NULL CHECK(total>=0)
);
GO
IF OBJECT_ID(N'dbo.DetalleVenta',N'U') IS NULL
CREATE TABLE dbo.DetalleVenta(
 numero_venta INT NOT NULL,
 numero_linea INT NOT NULL,
 codigo_medicamento NVARCHAR(20) NOT NULL,
 nombre_medicamento NVARCHAR(150) NOT NULL,
 cantidad INT NOT NULL CHECK(cantidad>0),
 precio_unitario DECIMAL(12,2) NOT NULL CHECK(precio_unitario>=0),
 CONSTRAINT PK_DetalleVenta PRIMARY KEY(numero_venta,numero_linea),
 CONSTRAINT FK_DetalleVenta_Venta FOREIGN KEY(numero_venta) REFERENCES dbo.Venta(numero) ON DELETE CASCADE
);
GO
/* Datos iniciales solo si la tabla está vacía. */
IF NOT EXISTS(SELECT 1 FROM dbo.Usuario)
BEGIN
 INSERT dbo.Usuario(codigo,nombre,usuario,clave,rol,activo) VALUES
 (N'U001',N'Administrador',N'admin',N'admin123',N'ADMIN',1),
 (N'U002',N'Empleado FarmaVida',N'empleado',N'Farma2026',N'EMPLEADO',1);
END;
IF NOT EXISTS(SELECT 1 FROM dbo.Medicamento)
BEGIN
 INSERT dbo.Medicamento(codigo,nombre,categoria,precio,stock,activo) VALUES
 (N'M001',N'Paracetamol 500 mg',N'Analgésico',0.50,120,1),
 (N'M002',N'Amoxicilina 500 mg',N'Antibiótico',1.20,80,1),
 (N'M003',N'Alcohol medicinal 70%',N'Antiséptico',4.50,35,1),
 (N'M004',N'Loratadina 10 mg',N'Antialérgico',0.80,60,1),
 (N'M005',N'Vitamina C 1 g',N'Vitaminas',1.00,8,1);
END;
GO
PRINT N'FarmaVidaDB está preparada.';
PRINT N'Usuario SQL: farmavida_app';
PRINT N'Contraseña SQL: FarmaVida#2026_DB';
GO
