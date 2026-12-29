-- La in medlem Kalle Nilsson
INSERT INTO MEDLEM
(MedlemID, Namn, Epost, Telefon, Fodelsedag, NivaID)
VALUES
(6, 'Kalle Nilsson', 'Kalle@gmail.com', '0701234567', '1998-06-15', 1);

-- Uppdaterade Kalle Nilsson Från Bas till Premium nivå
UPDATE MEDLEM
SET NivaID = 3
WHERE MedlemID = 6;

-- Tar bort Sten Svensson från gruppträning 1
DELETE FROM TRANINGSANMALAN
WHERE GruppTraningID = 1
AND MedlemID = 3;