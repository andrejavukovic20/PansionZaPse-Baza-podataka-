/*Napisati proceduru koja ce za prosljedjeni id TIPIDSJ izlistati podatke o smjestajnim jedinicama koje pripadaju 
tom tipu:

U zaglavlju treba da stoji:
	Stanje smjestajnih jedinica tipa <nazivTipaSJ> ciji je id <id TipaSJ> je sljedece:
	
Zatim slijedi lista smjestajnih jedinica koje pripadaju tom tipu sa sljedecim podacima: redni broj, sjID, 
nazivSJ, obracunskaCijena, status smjestajne jedinice. Sortirano po sjID rastuce.

Na kraju ispisati:
	Ukupna cijena tipova smjestajnih jedinica sa ID = <tipSJID>: 
	Ukupno smjestajnih jedinica: <Ukupno smjestajnih jedinica odredjenog tipa>

Ako nema podataka o tipu smjestajne jedinice ispisati odg poruku.
*/
if object_id('Pansion.procedura1', 'P') is not null
	drop proc Pansion.procedura1
go
create proc Pansion.procedura1
	@tipSJID as numeric(10)
as
begin
	declare @nazivTipaSJ as varchar(30) = (select nazivTipaSJ from Pansion.TipSJ where tipSJID = @tipSJID)

	declare @rbr as numeric(10),
			@SmjestajnaJedID as numeric(10),
			@nazivSmjesJed as varchar(10),
			@obracunskaCijena as numeric(10),
			@status as varchar(20)

			set @rbr = 1

	declare @ukupnoTipovaSJ as numeric(10) = (select COUNT(tipSJID) from Pansion.TipSJ where tipSJID = @tipSJID)
	declare @ukupnoSmjestajnihJed as numeric(10) = (select COUNT(sjID) from Pansion.SmjestajnaJed where tipSJID =@tipSJID)
	
	if exists(select * from Pansion.TipSJ where tipSJID = @tipSJID)
	begin
		if(@ukupnoTipovaSJ > 0)
		begin
			print concat('Stanje smjestajnih jedinica tipa ', @nazivTipaSJ, ' ciji je ID = ', convert(varchar, @tipSJID), ' je sljedeci: ')

			declare cursor_jedinice cursor for
			select s.sjID, s.nazivSJ, isnull(z.obracunskaCijena, '/'), st.nazivSSJ
			from Pansion.SmjestajnaJed s join Pansion.TipSJ tsj on (s.tipSJID = tsj.tipSJID)
										join  Pansion.Zahtjev z on (tsj.tipSJID = z.tipSJID)
										  join Pansion.StatusSJ st on (s.statusSJID = st.statusSJID)
			where s.tipSJID = @tipSJID
			order by s.sjID asc

			open cursor_jedinice
			fetch next from cursor_jedinice into @SmjestajnaJedID, @nazivSmjesJed,  @obracunskaCijena , @status
			while(@@FETCH_STATUS = 0)
			begin
				print convert(varchar, @rbr) + ' Smjestajna jedinica ID =' +convert(varchar, @SmjestajnaJedID) + ' sa nazivom ' 
					+ @nazivSmjesJed + ', ima obracunsku cijenu ' + coalesce(convert(varchar, @obracunskaCijena), '/') + ' i status ' + @status
				set @rbr = @rbr + 1
				fetch next from cursor_jedinice into @SmjestajnaJedID, @nazivSmjesJed,  @obracunskaCijena , @status
			end
			
			close cursor_jedinice
			deallocate cursor_jedinice

			declare @ukupnaCijena as numeric(10)
			set @ukupnaCijena = (select sum(obracunskaCijena) from Pansion.Zahtjev where tipSJID =@tipSJID)

			print concat('Ukupna cijena tipova smjestajnih jedinica sa ID = ',convert(varchar, @tipSJID),': ', convert(varchar, @ukupnaCijena))
			print concat('Ukupno smjestajnih jedinica: ', convert(varchar, @ukupnoSmjestajnihJed))
		end
	end
	else 
	begin
		raiserror('Ne postoje podaci o tipu smjestajne jedinice sa prosljedjenim ID.', 16,0)
	end
end
exec Pansion.procedura1 1
exec Pansion.procedura1 3
exec Pansion.procedura1 15




/*Napisati proceduru koja ce za prosljedjeni tipSJID izlistati podatke o zahtjevima koji su podnijeti za taj tip smjestajne jedinice.

U zaglavlju treba da stoji:
	Stanje smjestajnih jedinica tipa <nazivTipaSJ> ciji je id <tipSJID> ima sljedece zahtjeve:
	
Zatim slijedi lista tipova smjestajnih jedinica koje se odnose na dati zahtjev: redni broj, sjID, 
nazivSJ, obracunskaCijena, status smjestajne jedinice. Sortirano po nazivu smjestajne jedinice rastuce
i obracunskoj cijeni opadajuce.

Na kraju ispisati:
	Ukupno zahtjeva: <koliko ima zahtjeva na koji se odnose na dati tip smjestajne jedinice>
	Ukupno tipova smjestajnih jedinica: <koliko ima smjestajnih jedinica tog tipa>
	
Ako ne postoje podaci o tom tipu smjestajne jedinice ispisati odgovarajucu poruku.*/

if object_id('Pansion.procedura2', 'P') is not null
	drop proc Pansion.procedura2
go
create proc Pansion.procedura2
	@tipSJID as numeric(10)
as
begin
	declare @nazivTipaSJ as varchar(30) = (select nazivTipaSJ from Pansion.TipSJ where tipSJID = @tipSJID)
	declare @rbr as numeric(10),
			@SmjestajnaJedID as numeric(10),
			@nazivSmjesJed as varchar(10),
			@obracunskaCijena as numeric(10),
			@status as varchar(20)
			
			set @rbr = 1

	declare @ukupnoTipovaSJ as numeric(10) = (select COUNT(*) from Pansion.SmjestajnaJed s join Pansion.TipSJ tsj on s.tipSJID=tsj.tipSJID
															join Pansion.Zahtjev z on(tsj.tipSJID = z.tipSJID)  where tsj.tipSJID = @tipSJID)
	declare @ukupnoZahtjeva as numeric(10) = (select COUNT(zahtjevID) from Pansion.Zahtjev)
	
	if(@ukupnoTipovaSJ > 0)
	begin
		
		print concat('Tip smjestajne jedinice ', @nazivTipaSJ, ' ciji je ID = ', convert(varchar, @tipSJID), ' ima sljedece zahtjeve: ')

		declare cursor_tipovi1 cursor for
		select s.sjID, s.nazivSJ,tsj.nazivTipaSJ, z.obracunskaCijena, st.nazivSSJ
		from Pansion.SmjestajnaJed s left join Pansion.TipSJ tsj on (s.tipSJID = tsj.tipSJID)
										left join Pansion.Zahtjev z on(tsj.tipSJID = z.tipSJID)
										left join Pansion.StatusSJ st on (s.statusSJID = st.statusSJID)

		where tsj.tipSJID = @tipSJID
		order by s.nazivSJ asc, z.obracunskaCijena desc

		open cursor_tipovi1 
		fetch next from cursor_tipovi1 into @SmjestajnaJedID, @nazivSmjesJed,@nazivTipaSJ, @obracunskaCijena, @status
		while(@@FETCH_STATUS = 0)
		begin
			print concat(convert(varchar, @rbr), ' Smjestajna jedinica sa ID = ', convert(varchar, @SmjestajnaJedID), ' sa nazivom ', @nazivSmjesJed, 
								' naziv tipa ', @nazivTipaSJ, ', ima obracunsku cijenu ', convert(varchar, @obracunskaCijena), ' i status ', @status)
			set @rbr = @rbr +1
			fetch next from cursor_tipovi1 into @SmjestajnaJedID, @nazivSmjesJed, @nazivTipaSJ, @obracunskaCijena, @status
		end

		close cursor_tipovi1
		deallocate cursor_tipovi1

		print concat('Ukupno podensenih zahtjeva za smjestajnu jedinicu ciji je tip ID = ',convert(varchar, @tipSJID), ': ',convert(varchar, @ukupnoTipovaSJ))
		print concat('Ukupno zahtjeva: ', convert(varchar, @ukupnoZahtjeva))
	end
	else
	begin
		raiserror('Ne postoje podaci o tipu smjestajne jedinice sa prosljedjenim ID.', 16,0)
	end
end

exec Pansion.procedura2 1
exec Pansion.procedura2 8
exec Pansion.procedura2 11



