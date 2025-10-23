-- 1. Mostre os dados das gravadoras e seus álbuns
SELECT gravadoras.nome AS Gravadora, gravadoras.pais, albuns.titulo AS Album, albuns.ano_lancamento FROM gravadoras 
INNER JOIN albuns ON gravadoras.idgravadora = albuns.idgravadora 

-- 2. Mostre os dados de um álbum e suas músicas
SELECT musicas.titulo AS Música, musicas.duracao, albuns.titulo AS Album, albuns.ano_lancamento FROM albuns
INNER JOIN musicas ON albuns.idalbum = musicas.idalbum

-- 3. Mostre a soma total das músicas de cada álbum
SELECT albuns.titulo AS Album, albuns.ano_lancamento, count(musicas.idalbum) as Faixas FROM albuns
INNER JOIN musicas ON albuns.idalbum = musicas.idalbum
GROUP BY musicas.idalbum;

-- 4. Mostre os dados dos artistas e seus álbuns
SELECT artistas.nome AS Artista, artistas.nacionalidade, albuns.titulo AS Album, albuns.ano_lancamento FROM artistas 
INNER JOIN albuns ON artistas.idartista = albuns.idartista

-- 5. Mostre os artistas e para aqueles que tem premiação, dados da premiação
SELECT artistas.nome AS Artista, premios.descricao AS Premio, premios.data_premiacao FROM artistas 
left JOIN premios ON artistas.idartista = premios.idartista

-- 6. Mostre os dados dos artistas, seus álbuns e suas respectivas músicas
SELECT nome AS Artista, nacionalidade, albuns.titulo AS Album, albuns.ano_lancamento, musicas.titulo AS Música, musicas.duracao 
FROM artistas
INNER JOIN albuns ON artistas.idartista = albuns.idartista
INNER JOIN musicas ON albuns.idalbum = musicas.idalbum

-- 7. Mostre o total de músicas de cada artista
SELECT artistas.nome AS Artista, count(musicas.idmusica) as Faixas
FROM artistas
INNER JOIN albuns ON artistas.idartista = albuns.idartista
INNER JOIN musicas ON albuns.idalbum = musicas.idalbum
GROUP BY artistas.nome;

-- 8. Mostre os artistas que tiveram álbuns entre os anos de 2000 e 2010
SELECT artistas.nome AS Artista, artistas.nacionalidade, albuns.titulo AS Album, albuns.ano_lancamento FROM artistas
INNER JOIN albuns ON artistas.idartista = albuns.idartista
WHERE albuns.ano_lancamento BETWEEN 2000 AND 2010
 
-- 9. Mostre os artistas que não tiveram álbuns em 2000
SELECT artistas.nome AS Artista, artistas.nacionalidade, albuns.titulo AS Album, albuns.ano_lancamento FROM artistas
INNER JOIN albuns ON artistas.idartista = albuns.idartista
WHERE albuns.ano_lancamento < 2000

-- 10. Mostre a gravadora dos álbuns, os respectivos artistas daquele álbum
SELECT gravadoras.nome AS Gravadora, albuns.titulo AS Album, artistas.nome AS Artista FROM gravadoras 
INNER JOIN albuns ON gravadoras.idgravadora = albuns.idgravadora 
INNER JOIN artistas ON albuns.idartista = artistas.idartista

-- 11. Mostre o total de cópias vendidas para cada álbum, mostre também o nome do artista do álbum
SELECT artistas.nome AS Artista, albuns.titulo AS Album, SUM(vendas.copias) as Cópias FROM artistas 
INNER JOIN albuns ON artistas.idartista = albuns.idartista
INNER JOIN vendas ON albuns.idalbum = albuns.idalbum
GROUP BY vendas.idalbum

-- 12.  Mostre o total de cópias de álbuns vendidos por gravadora, em cada ano
SELECT gravadoras.idgravadora, gravadoras.nome AS Gravadora, albuns.titulo AS Album, sum(vendas.copias) as Cópias, vendas.ano FROM gravadoras
INNER JOIN albuns ON gravadoras.idgravadora = albuns.idgravadora
inner JOIN vendas ON albuns.idalbum = vendas.idalbum 
GROUP BY albuns.idgravadora