CREATE TABLE MEDLEMSNIVA (
    NivaID INT PRIMARY KEY,
    NivaNamn VARCHAR(50) NOT NULL,
    Manadsavgift DECIMAL(10,2) NOT NULL,
    MaxBokningsdagar INT NOT NULL,

    CONSTRAINT CHK_Medlemsniva_Manadsavgift
    CHECK (Manadsavgift >= 0),

    CONSTRAINT CHK_Medlemsniva_MaxBokningsdagar
    CHECK (MaxBokningsdagar > 0)

);


CREATE TABLE MEDLEM (
    MedlemID INT PRIMARY KEY,
    Namn VARCHAR(50) NOT NULL,
    Epost VARCHAR(100) NOT NULL,
    Telefon VARCHAR(20) NOT NULL,
    Fodelsedag DATE NOT NULL,
    NivaID INT NOT NULL,

    CONSTRAINT FK_Medlem_Medlemsniva
        FOREIGN KEY (NivaID)
        REFERENCES MEDLEMSNIVA(NivaID),

    CONSTRAINT UQ_Medlem_Epost
        UNIQUE (Epost)
);


CREATE TABLE BANA (
    BanaID INT PRIMARY KEY,
    BanaNr INT NOT NULL,
    Typ VARCHAR(20) NOT NULL,
    ArSingelbana BIT NOT NULL,

    CONSTRAINT UQ_Bana_BanaNr
        UNIQUE (BanaNr),

    CONSTRAINT CHK_Bana_Typ
    CHECK (Typ IN ('Inomhus', 'Utomhus'))
);

CREATE TABLE TRANARE (
    TranareID INT PRIMARY KEY,
    Namn VARCHAR(50) NOT NULL,
    LicensNiva VARCHAR(50) NOT NULL
);


CREATE TABLE BOKNING (
    BokningID INT PRIMARY KEY,
    MedlemID INT NOT NULL,
    BanaID INT NOT NULL,
    StartTid DATETIME2(0) NOT NULL,
    Langd INT NOT NULL,
    MaxSpelare INT NOT NULL,
    AvbokadTid DATETIME2(0) NULL,

    CONSTRAINT CHK_Bokning_Langd
    CHECK (Langd IN (60, 90)),

    CONSTRAINT FK_Bokning_Medlem
        FOREIGN KEY (MedlemID)
        REFERENCES MEDLEM(MedlemID),

    CONSTRAINT FK_Bokning_Bana
        FOREIGN KEY (BanaID)
        REFERENCES BANA(BanaID),

    CONSTRAINT UQ_Bokning_Bana_StartTid
        UNIQUE (BanaID, StartTid),

     CONSTRAINT CHK_Bokning_MaxSpelare
        CHECK (MaxSpelare BETWEEN 1 AND 3)

);
 -- BOKNING_DELTAGARE

CREATE TABLE BOKNING_DELTAGARE (
    BokningID INT NOT NULL,
    MedlemID INT NOT NULL,

    CONSTRAINT PK_Bokning_Deltagare
        PRIMARY KEY (BokningID, MedlemID),

    CONSTRAINT FK_BD_Bokning
        FOREIGN KEY (BokningID)
        REFERENCES BOKNING(BokningID),

    CONSTRAINT FK_BD_Medlem
        FOREIGN KEY (MedlemID)
        REFERENCES MEDLEM(MedlemID)
);


-- GRUPPTRÄNING
CREATE TABLE GRUPPTRANING (
    GruppTraningID INT PRIMARY KEY,
    TranareID INT NOT NULL,
    BanaID INT NOT NULL,
    StartTid DATETIME2(0) NOT NULL,
    MaxDeltagare INT NOT NULL,

    CONSTRAINT FK_Grupptraning_Tranare
        FOREIGN KEY (TranareID)
        REFERENCES TRANARE(TranareID),

    CONSTRAINT FK_Grupptraning_Bana
        FOREIGN KEY (BanaID)
        REFERENCES BANA(BanaID),

    CONSTRAINT CHK_Grupptraning_MaxDeltagare
    CHECK (MaxDeltagare > 0)

);


CREATE TABLE TRANINGSANMALAN (
    GruppTraningID INT NOT NULL,
    MedlemID INT NOT NULL,

    CONSTRAINT PK_Traningsanmalan
        PRIMARY KEY (GruppTraningID, MedlemID),

    CONSTRAINT FK_TA_Grupptraning
        FOREIGN KEY (GruppTraningID)
        REFERENCES GRUPPTRANING(GruppTraningID),

    CONSTRAINT FK_TA_Medlem
        FOREIGN KEY (MedlemID)
        REFERENCES MEDLEM(MedlemID)
);
