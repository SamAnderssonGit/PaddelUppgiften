-- Skapar login för applikationen
CREATE LOGIN PadelAppLogin
WITH PASSWORD = 'MYPASSWORD123!';
GO

USE PADDELUPPGIFTEN;
GO

CREATE USER PadelAppUser
FOR LOGIN PadelAppLogin;
GO

CREATE TABLE dbo.MEDLEMSKONTO (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    MedlemID INT NOT NULL,
    Email NVARCHAR(256) NOT NULL UNIQUE,
    PasswordHash NVARCHAR(255) NOT NULL,
    IsActive BIT NOT NULL DEFAULT 1,

    CONSTRAINT FK_Medlemskonto_Medlem
        FOREIGN KEY (MedlemID)
        REFERENCES dbo.MEDLEM(MedlemID),

    CONSTRAINT UQ_Medlemskonto_Medlem
        UNIQUE (MedlemID)
);
GO

-- Ger rättigheter till PadelAppuser för att läsa

GRANT SELECT ON dbo.MEDLEM TO PadelAppUser;
GRANT SELECT ON dbo.MEDLEMSNIVA TO PadelAppUser;
GRANT SELECT ON dbo.BANA TO PadelAppUser;
GRANT SELECT ON dbo.BOKNING TO PadelAppUser;
GRANT SELECT ON dbo.BOKNING_DELTAGARE TO PadelAppUser;
GRANT SELECT ON dbo.TRANARE TO PadelAppUser;
GRANT SELECT ON dbo.GRUPPTRANING TO PadelAppUser;
GRANT SELECT ON dbo.TRANINGSANMALAN TO PadelAppUser;

-- Ger rättigheter att skapa bokningar och anmälningar
GRANT INSERT ON dbo.BOKNING TO PadelAppUser;
GRANT INSERT ON dbo.BOKNING_DELTAGARE TO PadelAppUser;
GRANT INSERT ON dbo.TRANINGSANMALAN TO PadelAppUser;

-- Ger rättighet att uppdatera bokningar
GRANT UPDATE ON dbo.BOKNING TO PadelAppUser;

-- Ger PadelAppUser åtkomst till medlemskonton med behörighet att läsa, lägga till och uppdatera
GRANT SELECT ON dbo.MEDLEMSKONTO TO PadelAppUser;
GRANT INSERT ON dbo.MEDLEMSKONTO TO PadelAppUser;
GRANT UPDATE ON dbo.MEDLEMSKONTO TO PadelAppUser;
GO