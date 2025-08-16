--1. TABELA STATUS_SMJESTAJNE_JEDINICE +
INSERT INTO Pansion.StatusSJ
values((next value for Pansion.statusSJID ),'Slobodna')
INSERT INTO Pansion.StatusSJ
values((next value for Pansion.statusSJID ),'Zauzeta')

SELECT * from Pansion.StatusSJ


--2. TABELA VSRTA_HRANE +
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID), 'Suva hrana')
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID), 'Vlazna hrana')
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID), 'Medicinska hrana')
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID), 'Poslastice')
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID ), 'Sirova hrana')
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID), 'Zamrznuta hrana')
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID), 'Hrana u konzervi')
INSERT INTO Pansion.VrstaHR
values((next value for Pansion.vrHraneID), 'Dodaci ishrani')

SELECT * from Pansion.VrstaHR

--3. TABELA TIP_SMJESTAJNE_JEDINICE +
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Jednosobna', '2000')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Dvosobna', '2500')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Jednosobna', '1200')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Jednosobna', '2100')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Dvosobna', '2250')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Jednosobna', '1500')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Dvosobna', '3000')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Jednosobna', '1400')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Jednosobna', '2000')
INSERT INTO Pansion.TipSJ
values((next value for Pansion.tipSJID), 'Dvosobna', '3000')

SELECT * from Pansion.TipSJ



--4. TABELA PROIZVOD +
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Darling govedina', 4580, '2')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Josera hrana za pse', 6609, '4')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Advance hrana', 5680, '5')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Trixie mlijeko', 940, '8')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Oropharma mlijeko', 2400, '3')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Trixie poslastica', 380, '10')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Vitaminski stapici', 860, '30')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Plaisir pasteta', 119, '10')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Plaisir preliv',60, '4')
INSERT INTO Pansion.Proizvod
values((next value for Pansion.proizvodID), 'Vitaminske tabelete', 2190, '3')

SELECT * from Pansion.Proizvod

--5. TABELA SMJESTAJNA JEDINICA +
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Nora', 1,1)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Lea', 2,2)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Kiki', 3,2)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Leo', 6,2)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Tea', 5,2)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Rio', 8,1)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Koko', 4,2)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Rea', 10,2)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Lili', 7,2)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Astri', 9,1)
INSERT INTO Pansion.SmjestajnaJed
values((next value for Pansion.sjID), 'Poni', 1,1)

SELECT * from Pansion.SmjestajnaJed


--6. TABELA HRANA +
INSERT INTO Pansion.Hrana
values(1, 1)
INSERT INTO Pansion.Hrana
values(2, 1)
INSERT INTO Pansion.Hrana
values(3, 3)
INSERT INTO Pansion.Hrana
values(4, 2)
INSERT INTO Pansion.Hrana
values(5, 2)
INSERT INTO Pansion.Hrana
values(6, 4)
INSERT INTO Pansion.Hrana
values(7, 8)
INSERT INTO Pansion.Hrana
values(8, 7)

SELECT * from Pansion.Hrana



--7. TABELA ZAHTJEV
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-03-20', 4, '2022-04-15', '2022-04-01' , 28000, 1, 1)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-02-02', 2, '2022-03-10', '2022-03-03' , 8400, 3, 3)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-03-10', 1, '2022-03-20', '2022-03-22' , 5000 , 9, 2)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-03-11', 3, '2022-04-15', '2022-04-10' , 8100, 6, 4)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-03-11', 4, '2022-04-16', '2022-04-06' , 22500, 5, 5)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-03-22', 2, '2022-04-29', '2022-04-28' , 3000, 7, 9)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-01', 3, '2022-05-01', '2022-04-25' , 7200, 3, 3)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-05', 4, '2022-04-28', '2022-04-20' , 20000, 2, 10)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-05', 2, '2022-04-17', '2022-04-15' , 3000, 8, 6)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-10', 3, '2022-05-13', '2022-05-02' , 22500, 1, 1)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-11', 3, '2022-05-10', '2022-05-02' , 24000, 1, 1)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-11', 3, '2022-05-10', '2022-05-02' , 24100, 1, 1)
INSERT INTO Pansion.Zahtjev
values((next value for Pansion.zahtjevID), '2022-04-11', 3, '2022-05-10', '2022-05-02' , 20000, 1, 11)

SELECT * from Pansion.Zahtjev

--8. TABELA IMA HRANU 
INSERT INTO Pansion.ImaHranu
values(1, 3, 400)
INSERT INTO Pansion.ImaHranu
values(2, 4, 0)
INSERT INTO Pansion.ImaHranu
values(3, 6, 550)
INSERT INTO Pansion.ImaHranu
values(4, 5, 0)
INSERT INTO Pansion.ImaHranu
values(6, 7, 250)
INSERT INTO Pansion.ImaHranu
values(8, 1, 1000)
INSERT INTO Pansion.ImaHranu
values(9, 2, 500)
INSERT INTO Pansion.ImaHranu
values(10, 9, 250)
INSERT INTO Pansion.ImaHranu
values(5, 8, 300)
INSERT INTO Pansion.ImaHranu
values(7, 10, 0)

SELECT * from Pansion.ImaHranu


--9. TABELA OBROK
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'12:00',1)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'09:10', 2)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'12:10',3)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'15:30',4)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'08:00',5)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'10:25',6)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'12:50',7)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'11:00',8)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'20:15',9)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),'19:00',10)
INSERT INTO Pansion.Obrok
values((next value for Pansion.rbrObr),null,11)

SELECT * from Pansion.Obrok


--10. TABELA REALIZOVANI OBROK
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '12:00', 150, 'Pas mora da jede iskljucivo hranu koju je donio vlasnik i u manjim kolicinama.',1 ,1)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '19:30', 300, 'Nema napomene.', 10,10)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '09:20', 500, 'Pas ima alergiju na hranu koja sadrzi odredjeni protein, kao sto je protein iz zitarica',2 ,2)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '12:05', 970, 'Psu se daje samo hrana koja sadrzi procenat masti od 15% do malo iznad 20%',3 ,3)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '15:30', 450, 'Nema napomene.',4 ,4)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '08:00', 200, 'Uz svaki obrok potrebno mu je dati i jednu vitaminsku tabletu ', 5,5)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '10:30', 150, 'Nema napomene.', 6,6)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '13:00', 340, 'Nema napomene.',7 ,7)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '11:00', 750, 'Pas je alergican na mlijecne proizvode.', 8, 8)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '20:40', 600, 'Nema napomene.', 9,9)
INSERT INTO Pansion.RealizovaniObr
values((next value for Pansion.idRobr), '20:45', 600, null , 11,11)

SELECT * from Pansion.RealizovaniObr

--11. TABELA SADRZI HRANU
INSERT INTO Pansion.SadrziHranu
values(1,1, 150)
INSERT INTO Pansion.SadrziHranu
values(3,1, 550)
INSERT INTO Pansion.SadrziHranu
values(4,2, 980)
INSERT INTO Pansion.SadrziHranu
values(9,3, 750)
INSERT INTO Pansion.SadrziHranu
values(6,4, 200)
INSERT INTO Pansion.SadrziHranu
values(5,8, 500)
INSERT INTO Pansion.SadrziHranu
values(7, 3, 200)
INSERT INTO Pansion.SadrziHranu
values(10, 2, 600)
INSERT INTO Pansion.SadrziHranu
values(8, 3, 340)
INSERT INTO Pansion.SadrziHranu
values(11, 1, 600)
SELECT * from Pansion.SadrziHranu

-- 12. TABELA SADRZI
INSERT INTO Pansion.Sadrzi
values(1, 1, 1, 150)
INSERT INTO Pansion.Sadrzi
values(2, 2, 2, 500 )
INSERT INTO Pansion.Sadrzi
values(3, 3, 3, 980)
INSERT INTO Pansion.Sadrzi
values(4, 4, 4, 750)
INSERT INTO Pansion.Sadrzi
values(5,5, 5, 200)
INSERT INTO Pansion.Sadrzi
values(6, 6, 6, 400)
INSERT INTO Pansion.Sadrzi
values(7, 7, 7, 300)
INSERT INTO Pansion.Sadrzi
values(8, 8, 8, 350)
INSERT INTO Pansion.Sadrzi
values(3, 9, 3, 750)
INSERT INTO Pansion.Sadrzi
values(1, 10, 1, 600)

SELECT * from Pansion.Sadrzi




