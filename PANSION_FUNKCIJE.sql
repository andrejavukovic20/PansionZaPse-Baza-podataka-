/*PRVA FUNKCIJA
Na osnovu cijene i kolicine proizvoda izracunati ukupnu cijenu. Ukoliko je kolicina proizvoda veca od 10, preduzece ima pravo na 
popust od 20%, a ukoliko je kolicina manja od 10 preduzece ima pravo na popust od 10%. */
if object_id('Pansion.Popust', 'F') is not null
	drop function Pansion.Popust
go
create function Pansion.Popust
(
	@kolicina as numeric(10),
	@cijena as numeric(10)
)
returns numeric(10)
as
begin
		declare @ukupnaCijena as numeric
		set @ukupnaCijena = @kolicina * @cijena;

		if(@kolicina > 10)
			begin
				declare @popust20 as numeric(10)
				set @popust20 = @ukupnaCijena * 0.20
				return (@popust20)
			end
		else if(@kolicina < 10) 
			begin
				declare @popust10 as numeric(10)
				set @popust10 = @ukupnaCijena * 0.10
				return (@popust10)
			end
			return (@ukupnaCijena)
end
go
select Pansion.Popust(2, 380) as 'Popust'


/*Kreirati funkciju koja na osnovu datuma prijema psa u pansion i datuma odjave psa
iz pansionu racuna obracunsku cijenu smjestaja.*/
IF object_id('Pansion.ObracunskaCijena', 'FN') is not null
	drop function Pansion.ObracunskaCijena
go
create function Pansion.ObracunskaCijena
(
	@datumSmjestanja as date,
	@datumOdjave as date,
	@aktuelnaCijena as numeric
)
returns numeric
as
begin
		declare @ukupnoDana  as numeric = (datediff(day, @datumSmjestanja, @datumOdjave))
		declare @ukupnaCijena as numeric = @aktuelnaCijena * @ukupnoDana

		return (@ukupnaCijena)
end
go
select Pansion.ObracunskaCijena( '2022-04-01', '2022-04-15', 2000) as 'Obracunska cijena'



