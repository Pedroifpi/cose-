https://github.com/EtoDoze/Trabalho_jorge.git
git clone https://github.com/EtoDoze/Trabalho_jorge.git
cd Trabalho_jorge

git branch -a

git checkout Roberto
# ou
git switch Roberto

git branch

gcc -o programa seu_arquivo.c
./programa


gcc -o sistema_academico main.c -lraylib -lGL -lm -lpthread -ldl -lrt -lX11




CREATE TABLE Circuito (
    Nome varchar(20) NULL,
    Cod_Circuito int NOT NULL,
    Extensao int NULL,
    Cod_Pais int NULL
);

ALTER TABLE Circuito
ADD PRIMARY KEY NONCLUSTERED (Cod_Circuito);


CREATE TABLE Equipe (
    Cod_Equipe int NOT NULL,
    Nome varchar(20) NULL,
    Cod_Pais int NULL
);

ALTER TABLE Equipe
ADD PRIMARY KEY NONCLUSTERED (Cod_Equipe);


CREATE TABLE Pais (
    Nome varchar(20) NULL,
    Cod_Pais int NOT NULL,
    Populacao int NULL
);

ALTER TABLE Pais
ADD PRIMARY KEY NONCLUSTERED (Cod_Pais);


CREATE TABLE Piloto (
    Nome varchar(20) NOT NULL,
    Cod_Piloto int NOT NULL,
    Data_Nasc datetime NULL,
    Cod_Equipe int NULL,
    Cod_Pais int NULL
);

ALTER TABLE Piloto
ADD PRIMARY KEY NONCLUSTERED (Cod_Piloto);


CREATE TABLE Prova (
    Data datetime NULL,
    Cod_Prova int NOT NULL,
    Situacao varchar(20) NULL,
    Cod_Circuito int NOT NULL
);

ALTER TABLE Prova
ADD PRIMARY KEY NONCLUSTERED (Cod_Prova);


CREATE TABLE Resultado (
    Cod_Prova int NOT NULL,
    Cod_Piloto int NOT NULL,
    Tempo_Prova int NULL,
    Colocacao_Final int NULL,
    Posicao_Grid int NULL,
    Melhor_Volta int NULL
);

ALTER TABLE Resultado
ADD PRIMARY KEY NONCLUSTERED (Cod_Prova, Cod_Piloto);


ALTER TABLE Circuito
ADD FOREIGN KEY (Cod_Pais)
REFERENCES Pais (Cod_Pais);

ALTER TABLE Equipe
ADD FOREIGN KEY (Cod_Pais)
REFERENCES Pais (Cod_Pais);

ALTER TABLE Piloto
ADD FOREIGN KEY (Cod_Pais)
REFERENCES Pais (Cod_Pais);

ALTER TABLE Piloto
ADD FOREIGN KEY (Cod_Equipe)
REFERENCES Equipe (Cod_Equipe);

ALTER TABLE Prova
ADD FOREIGN KEY (Cod_Circuito)
REFERENCES Circuito (Cod_Circuito);

ALTER TABLE Resultado
ADD FOREIGN KEY (Cod_Piloto)
REFERENCES Piloto (Cod_Piloto);

ALTER TABLE Resultado
ADD FOREIGN KEY (Cod_Prova)
REFERENCES Prova (Cod_Prova);
