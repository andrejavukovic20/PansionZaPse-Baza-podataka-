--SEKVENCE
if exists (select * from sys.sequences where name ='proizvodID')
	drop sequence  Pansion.proizvodID
if exists (select * from sys.sequences where name ='vrHraneID')
	drop sequence  Pansion.vrHraneID
if exists (select * from sys.sequences where name ='tipSJID')
	drop sequence  Pansion.tipSJID
if exists (select * from sys.sequences where name ='statusSJID')
	drop sequence  Pansion.statusSJID
if exists (select * from sys.sequences where name ='sjID')
	drop sequence  Pansion.sjID
if exists (select * from sys.sequences where name ='zahtjevID')
	drop sequence  Pansion.zahtjevID
if exists (select * from sys.sequences where name ='rbrObr')
	drop sequence  Pansion.rbrObr
if exists (select * from sys.sequences where name ='idRobr')
	drop sequence  Pansion.idRobr


--select * from sys.schemas
--select * from sys.sequences
--TABELE
IF OBJECT_ID('Pansion.Sadrzi', 'U') is not null
	DROP TABLE Pansion.Sadrzi

IF OBJECT_ID('Pansion.RealizovaniObr', 'U') is not null
	DROP TABLE Pansion.RealizovaniObr

IF OBJECT_ID('Pansion.SadrziHranu', 'U') is not null
	DROP TABLE Pansion.SadrziHranu

IF OBJECT_ID('Pansion.ImaHranu', 'U') is not null
	DROP TABLE Pansion.ImaHranu

IF OBJECT_ID('Pansion.Obrok', 'U') is not null
	DROP TABLE Pansion.Obrok

IF OBJECT_ID('Pansion.Zahtjev', 'U') is not null
	DROP TABLE Pansion.Zahtjev

IF OBJECT_ID('Pansion.SmjestajnaJed', 'U') is not null
	DROP TABLE Pansion.SmjestajnaJed

IF OBJECT_ID('Pansion.StatusSJ', 'U') is not null
	DROP TABLE Pansion.StatusSJ

IF OBJECT_ID('Pansion.TipSJ', 'U') is not null
	DROP TABLE Pansion.TipSJ

IF OBJECT_ID('Pansion.Hrana', 'U') is not null
	DROP TABLE Pansion.Hrana

IF OBJECT_ID('Pansion.VrstaHR', 'U') is not null
	DROP TABLE Pansion.VrstaHR

IF OBJECT_ID('Pansion.Proizvod', 'U') is not null
	DROP TABLE Pansion.Proizvod

IF SCHEMA_ID('Pansion') is not null
	DROP SCHEMA Pansion

go
CREATE SCHEMA Pansion
go


--Tip entiteta Proizvod 
create sequence Pansion.proizvodID as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.Proizvod
(
	proizvodID NUMERIC(10) not null,
	naziv VARCHAR(20) not null,
	cijena NUMERIC(10) not null,
	kolicina VARCHAR(10) not null,

	CONSTRAINT PK_Proizvod PRIMARY KEY(proizvodID)
)

--Tip entiteta Vrsta_Hrane
create sequence Pansion.vrHraneID as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.VrstaHR
(
	vrHraneID NUMERIC(5) not null,
	naziv VARCHAR(20) not null,

	CONSTRAINT PK_VrstaHR PRIMARY KEY(vrHraneID)
)

--Tip entiteta Hrana
CREATE TABLE Pansion.Hrana
(
	proizvodID NUMERIC(10) not null,
	vrHraneID NUMERIC(5) not null,

	CONSTRAINT PK_Hrana PRIMARY KEY(proizvodID),
	CONSTRAINT FK_Hrana_Proizvod FOREIGN KEY(proizvodID)
		REFERENCES Pansion.Proizvod(proizvodID),
	CONSTRAINT FK_Hrana_VrstaHR FOREIGN KEY(vrHraneID)
		REFERENCES Pansion.VrstaHR(vrHraneID)
)

-- Tip entiteta Tip_Smjestajna_jedinica
create sequence Pansion.tipSJID as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.TipSJ
(
	tipSJID NUMERIC(10) not null,
	nazivTipaSJ VARCHAR(30) not null,
	aktuelnaCijena NUMERIC(10) not null,

	CONSTRAINT PK_TipSJ PRIMARY KEY(tipSJID)
)

--Tip entiteta Status_sj
create sequence Pansion.statusSJID as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.StatusSJ
(
	statusSJID NUMERIC(2) not null,
	nazivSSJ VARCHAR(20) not null,

	CONSTRAINT PK_StatusSJ PRIMARY KEY(statusSJID)
)

-- Tip entiteta Smjestajna_jedinica
create sequence Pansion.sjID as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.SmjestajnaJed
(
	sjID NUMERIC(10) not null,
	nazivSJ VARCHAR(10) not null,
	tipSJID NUMERIC(10) not null,
	statusSJID NUMERIC(2) not null,

	CONSTRAINT PK_SmjestajnaJed PRIMARY KEY(sjID),
	CONSTRAINT FK_SmjestajnaJed_TipSJ FOREIGN KEY(tipSJID)
		REFERENCES Pansion.TipSJ(tipSJID),
	CONSTRAINT FK_SmjestajnaJed_StatusSJ FOREIGN KEY(statusSJID)
		REFERENCES Pansion.StatusSJ(statusSJID)
)

--Tip entiteta Zahtjev_za_pansion
create sequence Pansion.zahtjevID as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.Zahtjev
(
	zahtjevID NUMERIC(10) not null,
	datumPrijema DATE not null CHECK (datumPrijema <= getDate()),
	brojObr NUMERIC(5) not null,
	datumOdjave DATE not null CHECK (datumOdjave<=getDate()),
	datumSmjestanja DATE not null CHECK (datumSmjestanja<=getDate()),
	obracunskaCijena NUMERIC(10) not null CHECK(obracunskaCijena > 0),
	tipSJID NUMERIC(10) not null,
	sjID NUMERIC(10) not null,

	CONSTRAINT PK_Zahtjev PRIMARY KEY(zahtjevID),
	CONSTRAINT FK_Zahtjev_TipSJ FOREIGN KEY(tipSJID) 
		REFERENCES Pansion.TipSJ(tipSJID),
	CONSTRAINT FK_Zahtjev_SmjestajnaJed FOREIGN KEY(sjID) 
		REFERENCES Pansion.SmjestajnaJed(sjID)
)

--Tip entiteta Obrok
create sequence Pansion.rbrObr as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.Obrok
(
	rbrObr NUMERIC(5) not null,
	predlozenoVrijeme VARCHAR(10) null,
	zahtjevID NUMERIC(10) not null,

	CONSTRAINT PK_Obrok PRIMARY KEY(rbrObr,zahtjevID),
	CONSTRAINT FK_Obrok_Zahtjev FOREIGN KEY(zahtjevID) 
		REFERENCES Pansion.Zahtjev(zahtjevID)
)

--Tip entiteta Ima_hranu
CREATE TABLE Pansion.ImaHranu
(
	proizvodID NUMERIC(10) not null,
	zahtjevID NUMERIC(10) not null,
	kolicinaDonijeteHR NUMERIC(10) not null,

	CONSTRAINT PK_ImaHranu PRIMARY KEY(proizvodID, zahtjevID),
	CONSTRAINT FK_ImaHranu_Proizvod FOREIGN KEY(proizvodID)
		REFERENCES Pansion.Proizvod(proizvodID),
	CONSTRAINT FK_ImaHranu_Zahtjev FOREIGN KEY(zahtjevID)
		REFERENCES Pansion.Zahtjev(zahtjevID)
)

--Tip poveznika Sadrzi_hranu
CREATE TABLE Pansion.SadrziHranu
(
	idRobr NUMERIC(10) not null,
	proizvodID NUMERIC(10) not null,
	kolDateHr NUMERIC(5) not null CHECK (kolDateHr >=0),

	CONSTRAINT PK_SadrziHranu PRIMARY KEY(idRobr, proizvodID),
	CONSTRAINT FK_SadrziHranu_Proizvod FOREIGN KEY(proizvodID)
		REFERENCES Pansion.Proizvod(proizvodID)
)

--Tip entiteta Realizovani_Obrok
create sequence Pansion.idRobr as numeric
minvalue 1
start with 1
increment by 1
cycle
CREATE TABLE Pansion.RealizovaniObr
(
	idRobr NUMERIC(10) not null,
	vrijemeHranjenja VARCHAR(10) not null,
	kolPojedeneHR NUMERIC(10) not null CHECK (kolPojedeneHR >= 0),
	napomena VARCHAR(300) null,
	rbrObr NUMERIC(5) not null,
	zahtjevID NUMERIC(10) not null,

	CONSTRAINT PK_RealizovaniObr PRIMARY KEY(idRobr),
	CONSTRAINT FK_RealizovaniObr_Obrok FOREIGN KEY(rbrObr, zahtjevID)
		REFERENCES Pansion.Obrok(rbrObr, zahtjevID)

)

--Tip poveznika Sadrzi
CREATE TABLE Pansion.Sadrzi
(
	rbrObr NUMERIC(5) not null,
	zahtjevID NUMERIC(10) not null,
	vrHraneID NUMERIC(5) not null,
	kolicinaHrane VARCHAR(10) not null CHECK (kolicinaHrane >= 0),

	CONSTRAINT PK_Sadrzi PRIMARY KEY( rbrObr, zahtjevID, vrHraneID),
	CONSTRAINT FK_Sadrzi_Zahtjev FOREIGN KEY(zahtjevID)
		REFERENCES Pansion.Zahtjev(zahtjevID),
	CONSTRAINT FK_Sadrzi_VrstaHR FOREIGN KEY(vrHraneID)
		REFERENCES Pansion.VrstaHR(vrHraneID)

)

