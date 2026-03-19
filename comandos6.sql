-- database: ./db6.sqlite

CREATE TABLE Hospedes(
    HospedeID int primary key,
     NoneHospede TEXT);

CREATE TABLE Quartos(
    QuartoID int primary key,
     Tipo Quarto TEXT,
      PrecoDiaria DECIMAL(10,2) CHECK(PrecoDiario >= 0));

CREATE TABLE
  reservas (
    ReservaID INT PRIMARY KEY,
    Data DATE NOT NULL,
    HospedesID INT,
    QuartoID INT,
    DataCheckIN DATE,
    DataCheckOUT DATE,
    FOREIGN KEY (HospedesID) REFERENCES Hospedes (HospedesID),
    FOREIGN KEY (QuartoID) REFERENCES Quartos (QuartoID)
  );