INSERT INTO MEDLEMSNIVA (NivaID, NivaNamn, Manadsavgift, MaxBokningsdagar)
VALUES
(1, 'Bas', 199, 3),
(2, 'Plus', 299, 7),
(3, 'Premium', 399, 14);

INSERT INTO MEDLEM (MedlemID, Namn, Epost, Telefon, Fodelsedag, NivaID)
VALUES
(1, 'Erik Persson', 'Erik_Persson@hotmail.com', '070333465', '1996-03-12', 2),
(2, 'Anna Simonsson', 'Anna.Simonsson@hotmail.com', '07333472', '1994-02-11', 3),
(3, 'Sten Svensson', 'Sten_Svensson1@hotmail.com', '072698200', '1989-11-02', 1),
(4, 'Linus Bengtsson', 'Linus.Bengtsson@gmail.com', '07557382', '1993-05-22', 1),
(5, 'Sara Yving', 'Sara.Yving@gmail.com', '072245678', '1990-04-07', 2);

INSERT INTO BANA (BanaID, BanaNr, Typ, ArSingelbana)
VALUES
(1, 1, 'Inomhus',0),
(2, 2, 'Inomhus',1),
(3, 3, 'Utomhus',0),
(4, 4, 'Utomhus',1),
(5, 5, 'Utomhus',0);

INSERT INTO TRANARE (TranareID, Namn, LicensNiva)
VALUES
(1, 'Johan Magnusson', 'Grön'),
(2, 'Anna Berg', 'Blå'),
(3, 'Erik Lund', 'Grön'),
(4, 'Sara Holm', 'Blå'),
(5, 'Marcus Ek', 'Röd');

INSERT INTO BOKNING
(BokningID, MedlemID, BanaID, StartTid, Langd, MaxSpelare, AvbokadTid)
VALUES
(1, 1, 1, '2027-01-05 10:00:00', 60, 3, NULL),
(2, 2, 2, '2027-01-05 11:00:00', 90, 3, NULL),
(3, 3, 3, '2027-01-05 12:00:00', 60, 2, NULL),
(4, 4, 4, '2027-01-05 13:00:00', 90, 3, '2027-01-04 15:00:00'),
(5, 5, 5, '2027-01-05 14:00:00', 60, 1, NULL);

INSERT INTO BOKNING_DELTAGARE
(BokningID, MedlemID)
VALUES
(1, 2),
(1, 3),
(2, 1),
(3, 1),
(3, 2),
(5, 1),
(5, 2),
(4, 5);

INSERT INTO GRUPPTRANING
(GruppTraningID, TranareID, BanaID, StartTid, MaxDeltagare)
VALUES
(1, 1, 1, '2027-01-06 10:00:00', 8),
(2, 2, 2, '2027-01-06 12:00:00', 4),
(3, 3, 3, '2027-01-07 14:00:00', 6),
(4, 4, 4, '2027-01-07 16:00:00', 4),
(5, 5, 5, '2027-01-08 11:00:00', 8);

INSERT INTO TRANINGSANMALAN
(GruppTraningID, MedlemID)
VALUES
(1, 1),
(1, 2),
(1, 3),
(2, 1),
(2, 2),
(2, 3),
(2, 4),
(3, 2),
(5, 3),
(5, 4),
(5, 5);