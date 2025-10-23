create table statusjogador (
jogador int(1) not null primary key,
tutorialpass boolean
);

create table medalhas (
fase varchar(30) not null,
medalhapassa boolean,
medalhafauna boolean,
medalhaplatina boolean
);