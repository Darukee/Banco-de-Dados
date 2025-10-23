CREATE TABLE IF NOT EXISTS "statusjogador" (
	"id" INTEGER NOT NULL UNIQUE,
	"tutorialpass" BOOLEAN,
	PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS "medalhas" (
	"fase" VARCHAR NOT NULL UNIQUE,
	"medalhaconclusao" BOOLEAN,
	"medalhapreservacao" BOOLEAN,
	"medalhaprotecao" BOOLEAN,
	PRIMARY KEY("fase")
);
