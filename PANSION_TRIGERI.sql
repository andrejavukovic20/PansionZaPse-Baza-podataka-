/*Kreirati triger nad tabelom Pansion.Zahtjev koji prilikom unosa u tabelu prvo provjerava da li je datum odjave manji od datuma smjestanja. Ukoliko jeste,
prekida se iyvrsavanje i ispisuje se odgovarajuca poruka, a u suprotnom podaci se upisuju u tebelu Pansion.Zahtjev.*/
if OBJECT_ID('Pansion.KontrolaDatumaOdjave', 'TR') is not null
	drop trigger Pansion.KontrolaDatumaOdjave
go
create trigger Pansion.KontrolaDatumaOdjave
on Pansion.Zahtjev
instead of insert as
begin

	declare @datumSmjestanja date, @datumOdjave date                   
	select @datumSmjestanja = datumSmjestanja from inserted				
	select @datumOdjave = datumOdjave from inserted						
					
	if (@datumSmjestanja is not null and @datumOdjave is not null )		
	begin
		if (@datumOdjave < @datumSmjestanja)							
		begin
			raiserror (N'Datum odjave ne moze biti manji od datuma smjestanja!', 16, 1)
			return
		end
		else
		begin
			insert into Pansion.Zahtjev (ZahtjevId,DatumPrijema, brojObr, datumOdjave, datumSmjestanja, obracunskaCijena, tipSJID, sjID)  
			select zahtjevId, DatumPrijema, brojObr, datumOdjave, datumSmjestanja, obracunskaCijena, tipSJID, sjID
			from inserted
		print 'Upsjeno izvrseno.'
		end
	end
end

--Provjera trigera
insert into Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-25', 2, '2022-05-03', '2022-05-07', 20000, 1, 1)


insert into Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-30', 2, '2022-05-10', '2022-05-02', 20000, 1, 1)

select * from Pansion.Zahtjev

/*Kreitati triger nad tabelom Pansion.RealizovaniObr koji kontrolise unos realizovanih obroka samo za tekucu godinu.
Ako se godina smjestanja razlikuje od tekuce godine ispisati odgovarajucu poruku, a u suprotnom unijeti podatke o realizovanom obroku.*/
if OBJECT_ID('Pansion.RealizovaniObrokKontrola', 'TR') is not null
	drop trigger Pansion.RealiyovaniObrokKontrola
go
create trigger Pansion.RealizovaniObrokKontrola					
on Pansion.RealizovaniObr
instead of insert as
begin

	declare @datumSmjestanja date
	select @datumSmjestanja = z.datumSmjestanja from Pansion.Zahtjev z     
		join inserted i on z.zahtjevID = i.zahtjevID

	if (YEAR(@datumSmjestanja) != YEAR(GETDATE()))    
	begin
		raiserror (N'Realizovane obroke je moguce unijeti samo za tekucu godinu!', 16, 1)
		return
	end
	else
	begin
		insert into Pansion.RealizovaniObr(idRobr, vrijemeHranjenja, kolPojedeneHR, napomena, rbrObr, zahtjevID)
		select idRobr,vrijemeHranjenja, kolPojedeneHR, napomena, rbrObr,zahtjevID 
		from inserted
		print 'Uspjeno izvrseno.'

	end
end

--Provjera trigera
insert into Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2021-02-06', 3, '2021-01-07', '2021-01-01', 12000, 1, 1)

insert into Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '12:00', 120, 'Nema.', 1, 28)


insert into Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '12:00', 120, '', 1, 1)

