-- Fråga 1: Vilka bokningar finns på en viss bana i dag, med tid och namnet på den som bokat?
SELECT BOKNING.BokningID, BOKNING.StartTid, Medlem.Namn
FROM BOKNING
INNER JOIN MEDLEM ON BOKNING.MedlemID = MEDLEM.MedlemID
WHERE Bokning.BanaID = 2
AND BOKNING.StartTid BETWEEN '2027-01-05 00:00:00'
                         AND '2027-01-05 23:59:59'
ORDER BY BOKNING.StartTid;

-- Fråga 2: Visa alla spelare i en viss bokning – både den som bokat och medspelarna.
SELECT DISTINCT MEDLEM.Namn, 1 AS BokningsID
FROM MEDLEM
LEFT JOIN BOKNING ON MEDLEM.MedlemID = BOKNING.MedlemID
LEFT JOIN BOKNING_DELTAGARE ON MEDLEM.MedlemID = BOKNING_DELTAGARE.MedlemID
WHERE BOKNING.BokningID = 1 OR BOKNING_DELTAGARE.BokningID = 1;

-- Fråga 3: Vilka gruppträningar är fullbokade?
SELECT GRUPPTRANING.GruppTraningID, GRUPPTRANING.MaxDeltagare,
COUNT(TRANINGSANMALAN.MedlemID) AS AntalAnmalda
FROM GRUPPTRANING
INNER JOIN TRANINGSANMALAN ON GRUPPTRANING.GruppTraningID = TRANINGSANMALAN.GruppTraningID
GROUP BY GRUPPTRANING.GruppTraningID, GRUPPTRANING.MaxDeltagare
HAVING COUNT(TRANINGSANMALAN.MedlemID) >= GRUPPTRANING.MaxDeltagare;

-- Fråga 4: Hur många bokningar har varje bana haft den senaste månaden?
SELECT BANA.BanaNr,
COUNT(BOKNING.BokningID) AS AntalBokningar
FROM BANA
LEFT JOIN BOKNING ON BANA.BanaID = Bokning.BanaID
AND BOKNING.StartTid >= '2026-12-22'
AND BOKNING.StartTid <= '2027-01-22'
GROUP BY BANA.BanaNr
ORDER BY AntalBokningar DESC;

-- Fråga 5: Vilka medlemmar har inte gjort någon bokning eller deltagit i någon träning?
SELECT MEDLEM.Namn
FROM MEDLEM
LEFT JOIN BOKNING ON MEDLEM.MedlemID = BOKNING.MedlemID
LEFT JOIN BOKNING_DELTAGARE ON MEDLEM.MedlemID = BOKNING_DELTAGARE.MedlemID
LEFT JOIN TRANINGSANMALAN ON MEDLEM.MedlemID = TRANINGSANMALAN.MedlemID
WHERE BOKNING.BokningID IS NULL
AND BOKNING_DELTAGARE.BokningID IS NULL
AND TRANINGSANMALAN.MedlemID IS NULL;

-- Fråga 6: Vilka medlemmar på nivån Premium har spelat mest, räknat i antal bokningar?
SELECT MEDLEM.Namn, MEDLEMSNIVA.NivaNamn,
COUNT(BOKNING.BokningID) AS AntalBokningar
FROM MEDLEM
INNER JOIN MEDLEMSNIVA ON MEDLEM.NivaID = MEDLEMSNIVA.NivaID
LEFT JOIN BOKNING ON MEDLEM.MedlemID = BOKNING.MedlemID
WHERE MEDLEMSNIVA.NivaNamn = 'Premium'
GROUP BY MEDLEM.Namn, MEDLEMSNIVA.NivaNamn
ORDER BY AntalBokningar DESC;

-- Fråga 7: Hur stor är hallens månadsintäkt från medlemsavgifter per medlemsnivå?
SELECT MEDLEMSNIVA.NivaNamn, COUNT(MEDLEM.MedlemID) AS AntalMedlemmar, 
SUM(MEDLEMSNIVA.Manadsavgift) AS 'Manadsintakt i SEK'
FROM MEDLEMSNIVA
LEFT JOIN MEDLEM ON MEDLEMSNIVA.NivaID = MEDLEM.NivaID
GROUP BY MEDLEMSNIVA.NivaNamn, MEDLEMSNIVA.Manadsavgift
ORDER BY 'Manadsintakt i SEK' DESC;

-- Fråga 8: Vilken tränare har flest anmälda deltagare totalt?
SELECT TRANARE.Namn AS Tranare,COUNT(TRANINGSANMALAN.MedlemID) AS AntalAnmalda
FROM TRANARE
INNER JOIN GRUPPTRANING ON TRANARE.TranareID = GRUPPTRANING.TranareID
INNER JOIN TRANINGSANMALAN ON GRUPPTRANING.GruppTraningID = TRANINGSANMALAN.GruppTraningID
GROUP BY TRANARE.Namn
ORDER BY AntalAnmalda DESC;