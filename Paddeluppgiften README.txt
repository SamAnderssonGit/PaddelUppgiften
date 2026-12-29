04_security.sql och säkerhet i README

1. -- De känsliga uppgifterna i databsen är alla personuppgifter som finns som t.ex Namn, Epost, Telefon, Födelsedatum, bokningar och medlemsinloggningar. De ska bara kunnas synas och användas av användaren själv + systemet. 

2. -- Jag skapade ett separat login som heter `PadelAppLogin` och en databasanvändare som heter `PadelAppUser`. Dessa används för att ansluta till databasen. Jag har även gett användaren begränsade behörigheter med hjälp av `GRANT`, så att den bara kan göra det som behövs och inte mer.

Lösenordet ska inte skrivas direkt inne i koden, utan den ska sparas på en säkrare plats, t.ex att man har lösenordet sparat i en annan variabel och sedan kallar på variabeln istället. 

Genom att använda parameterisering så kan vi skydda oss mot SQL-injection. Då får alltså databsen frågan och värdet för sig, texten blir då aldrig ''ren'' kod. 

---------------------------------------------------------------------------------------------------------------------
3. Hur man kör SQL-skripten

Skripten ska köras i följande ordning:

(1) PADDELUPPGIFTEN CREATE – Skapar tabellerna och relationerna mellan dem.

(2) PADDELUPPGIFTEN SEEDS – Lägger in testdata i tabellerna.

(3) PADDELUPPGIFTEN QUERIES – Innehåller SQL-frågorna för uppgifterna.

(4) PADDELUPPGIFTEN INSERT,UPDATE,DELETE - Utför något verksamheten skulle behöva göra.

(5) PADDELUPPGIFTEN SECURITY – Skapar applikationens login och databasanvändare samt tilldelar behörigheter.

4. Ändringar i ER-diagrammet

Länk till slutliga ER Diagrammet: https://drive.google.com/file/d/1A5qKD6T44UZqUCEb3IzG86FOZG8F3eBi/view?usp=sharing

Efter den muntliga redovisningen gjorde jag två ändringar i databasen och ER diagrammet:

(1) Avbokade bokningar: Jag tog bort den separata tabellen för avbokningar. I stället lade jag till kolumnen AvbokadTid direkt i tabellen BOKNING. Kolumnen tillåter NULL, vilket betyder att den är tom om bokningen inte har avbokats. Om bokningen avbokas sparas datum och tid där.

(2) Inaktiva användare: Jag tog bort möjligheten att spara inaktiva användare. Istället tas användare bort när de inte längre ska finnas kvar i systemet. Detta eftersom det handlar om personuppgifter och man inte får behålla sådant för länge enligt lag.

---------------------------------------------------------------------------------------------------------------------

5. REFLEKTION

Jag tycker att databasen uppfyller de krav som fanns i uppgiften. Jag har skapat tabeller med relationer och begränsningar för att hålla koll på medlemmar, bokningar och gruppträningar. Jag la även till behörigheter för applikationen för att begränsa åtkomsten till databasen.

Ett designval jag gjorde var hur avbokningar skulle hanteras. Jag valde att lägga till kolumnen AvbokadTid direkt i tabellen BOKNING istället för att skapa en separat tabell för avbokningar.
En separat tabell hade gjort databasen mer komplicerad eftersom man hade behövt fler relationer och JOINs för att hämta informationen. Det hade även blivit mer information att hantera än vad som egentligen behövdes för uppgiften. Det räckte med att lägga till kolumnen AvbokadTid i bokningstabellen för simplicitet. Om bokningen inte är avbokad är värdet NULL, och om den avbokas sparas datum och tid för avbokningen.

En risk jag hade var att jag först ville spara inaktiva medlemmar i databasen istället för att ta bort dem. Det kunde innebära att personuppgifter sparades längre än nödvändigt, vilket kunde strida mot GDPR:s regler om hur länge personuppgifter fick sparas. Därför valde jag att ta bort inaktiva medlemmar helt istället.

Resultatet blev en databas där man kan hantera medlemmar, banor, bokningar och gruppträningar. Jag har även lagt till behörigheter för applikationen och skydd mot SQL-injektion genom parametrisering.

Om jag skulle utveckla databasen vidare hade jag velat lägga till betalningsfunktioner. Jag hade till exempel skapat en separat tabell för betalningar där man kan spara betalningsdatum, belopp och vilken medlem betalningen tillhör. Med det sättet skulle man kunna se vilka medlemmar som har betalat och vilka betalningar som saknas.
Jag hade även velat utveckla systemet med olika statistikfunktioner där man kan mäta vilka banor som är mest eftertraktade.

