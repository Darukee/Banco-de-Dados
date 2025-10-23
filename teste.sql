CREATE TABLE medalhas(
fase varchar(30) not null,
medalhaconclusao boolean,
medalhapreservacao boolean,
medalhaprotecao BOOLEAN,
maxpercentage float(10),
maxanimals int(1)
);

insert into medalhas values ('mataatlantica', FALSE, FALSE, FALSE, 0, 0);
insert into medalhas values ('cerrado', FALSE, FALSE, FALSE, 0, 0);
insert into medalhas values ('amazonia', FALSE, FALSE, FALSE, 0, 0);
insert into medalhas values ('pantanal', FALSE, FALSE, FALSE, 0, 0);
insert into medalhas values ('caatinga', FALSE, FALSE, FALSE, 0, 0);

UPDATE medalhas SET medalhaconclusao = FALSE, medalhapreservacao = FALSE, medalhaprotecao = false WHERE fase ='cerrado';

DELETE FROM medalhas WHERE medalhaconclusao = FALSE;

CREATE TABLE firsttime(
id int(1) not NULL PRIMARY key,
firstTimePlaying boolean,
firstTimePA boolean,
firstTimeAM boolean, 
firstTimeCE boolean, 
firstTimeCA boolean
);

insert into firsttime (id, firstTimePlaying, firstTimePA, firstTimeAM, firstTimeCE, firstTimeCA) values (1, TRUE, TRUE, TRUE, TRUE, true);