/* PRVI UPIT
Iz tabele Zahtjev izlistati, zahtjevID kao “Identifikacioni broj”, datumPrijema kao “Datum prijema zahtjeva”, datumSmjestanja kao “Datum smjestanja”, 
datumOdjave kao “Datum odjave”,  brojObr kao “Broj obroka”, tipSJID kao “Tip smjestajne jedinice” i sjID kao “Smjestajna jedinica”, 
samo one zahtjeve koji se odnose na tip smještajne jedinice sa jedinstvenim identifikacionim brojem 3. 
Podatke sortirati u rastućem redoslijedu po zahtjevID.*/
SELECT zahtjevID as 'Identifikacioni broj', datumPrijema as 'Datum prijema zahtjeva', datumSmjestanja as 'Datum smjestanja',
datumOdjave as 'Datum odjave', brojObr as 'Broj obroka', tipSJID as 'Tip smjestajne jedinice', sjID as 'Smjestajna jedinica'
FROM Pansion.Zahtjev
WHERE zahtjevID in (SELECT zahtjevID FROM Pansion.Zahtjev WHERE tipSJID = 3)
ORDER BY zahtjevID ASC;



/*DRUGI UPIT
Izlistati smještajne jedinice čiji naziv počinje na slovo L i jedinstveni identifikacioni broj smještajne jedinice čija je aktuelna cijena 
između 1500 i 3000 dinara. NazivSJ ispisati kao “Naziv smjestajne jedinice”, tipSJID kao “Tip smjestajne jedinice”. 
Podatke sortirati u opadajućem redoslijedu po tipSJID.*/
SELECT nazivSJ as 'Naziv smjestajne jedinice', tsj.tipSJID as 'Tip smjestajne jedinice'
FROM Pansion.SmjestajnaJed sj join Pansion.TipSJ tsj on (sj.tipSJID =  tsj.tipSJID)
WHERE nazivSJ like 'L%' and aktuelnaCijena between 1500 and 2500
ORDER BY tsj.tipSJID DESC;



/*TRECI UPIT
Iz tabele Obrok izlistati sve podatke o rbrObr kao “Redni broj obroka”, predloženo vrijeme hranjenja psa kao “Predlozeno vrijeme”. 
Ukoliko ne postoji predloženo vrijeme hranjenja ispisati “Nepoznato.”. Zatim, ukoliko postoji napomena ispisati “Vlasnik ima posebne zahtjeve”, 
u suprotnom ispisati “Nepoznato”. Podatke sortirati u opadajućem redoslijedu.*/
SELECT o.rbrObr as 'Redni broj obroka', isnull(cast(predlozenoVrijeme as varchar), 'Nepoznato') as 'Predlozeno vrijeme',
vrijemeHranjenja as 'Vrijeme hranjenja', iif(napomena is not null, 'Vlasnik ima posebne zahtjeve.', 'Nepoznato.') as 'Napomena'
FROM Pansion.Obrok o left join Pansion.RealizovaniObr ro on (o.rbrObr = ro.rbrObr)
ORDER BY o.rbrObr DESC;



/* ČETVRTI UPIT
Prikazati podatke o smjestajnoj jedinici: naziv tipa smjestajne jedinice, aktuelnu cijenu, datum prijema. Izlistati samo onaj tip smještajne jedinice 
za koju je podnijet zahtjev koji je hronoloski najstariji u bazi podataka.*/

SELECT TOP 1 nazivTipaSJ as 'Naziv tipa smjestajne jedinice', aktuelnaCijena as 'Aktuelna cijena', datumPrijema as 'Datum prijema'
FROM Pansion.TipSJ tsj join Pansion.Zahtjev z on (tsj.tipSJID = z.tipSJID)
join (SELECT tipSJID, min(datumPrijema) najstariji FROM Pansion.Zahtjev GROUP BY tipSJID)
novatab on (novatab.tipSJID = tsj.tipSJID)
WHERE datumPrijema = najstariji
ORDER BY datumPrijema ASC



/* PETI UPIT
Izlistati identifikacioni broj proizvoda kao “Proizvod_ID”, identifikacioni broj zahtjeva kao “Zahtjev_ID”, naziv proizvoda kao “Naziv”, 
kolicinu donijete hrane kao “Kolicina donijete hrane” i maksimalni cijenu za one proizvode čija je maksimalna cijena veća od 3000 dinara. 
U obzir uzeti samo one proizvode koje u nazivu sadrže slovo A. Podatke sortirati opadajuće po maksimalnoj cijeni proizvoda.*/
SELECT p.proizvodID as 'Proizvod_ID', zahtjevID as 'Zahtjev_ID', naziv as 'Naziv', kolicinaDonijeteHR as 'Kolicina donijete hrane', max(cijena) as 'Cijena'
FROM Pansion.Proizvod p join Pansion.ImaHranu ih on (p.proizvodID = ih.proizvodID)
WHERE naziv like '%a%'
GROUP BY p.proizvodID, zahtjevID, naziv, kolicinaDonijeteHR
HAVING max(cijena) > 3000
ORDER BY max(cijena) DESC;




