/* Seção 7 a 9
Parte 1
Ex 1 */
SELECT
    c.cliente_nome,
    co.conta_numero
FROM
    cliente c,
    conta co
WHERE
    c.cliente_cod = co.cliente_cliente_cod;

/*Ex 2 */

SELECT
    c.cliente_nome,
    a.agencia_nome
FROM
    cliente c,
    agencia a;

/*Ex 3 */

SELECT
    cli.cliente_nome,
    ag.agencia_cidade
FROM
    cliente cli
JOIN
    conta co ON cli.cliente_cod = co.cliente_cliente_cod
JOIN
    agencia ag ON co.agencia_agencia_cod = ag.agencia_cod;

/* Parte 2
Ex 4 */

SELECT
    SUM(saldo) AS saldo_total
FROM
    conta;

/*Ex 5 */

SELECT
    MAX(saldo) AS maior_saldo,
    AVG(saldo) AS media_saldo
FROM
    conta;

/*Ex 6 */

SELECT
    COUNT(*) AS total_de_contas
FROM
    conta;

/*Ex 7 */

SELECT
    COUNT(DISTINCT cidade) AS numero_cidades_distintas
FROM
    cliente;

/*Ex 8 */

SELECT
    conta_numero,
    NVL(saldo, 0) AS saldo
FROM
    conta;

/* Parte 3
Ex 9 */

SELECT
    c.cidade,
    AVG(co.saldo) AS media_saldo_por_cidade
FROM
    cliente c
JOIN
    conta co ON c.cliente_cod = co.cliente_cliente_cod
GROUP BY
    c.cidade;

/*Ex 10 */

SELECT
    c.cidade
FROM
    cliente c
JOIN
    conta co ON c.cliente_cod = co.cliente_cliente_cod
GROUP BY
    c.cidade
HAVING
    COUNT(co.conta_numero) > 3;

/*Ex 11 */

SELECT
    a.agencia_cidade,
    SUM(c.saldo) AS total_saldos
FROM
    agencia a
JOIN
    conta c ON a.agencia_cod = c.agencia_agencia_cod
GROUP BY
    ROLLUP(a.agencia_cidade);

/*Ex 12 */

SELECT cidade FROM cliente
UNION
SELECT agencia_cidade FROM agencia;

/* Seção 10
Parte 1
Ex 1 */

SELECT
    c.cliente_nome
FROM
    cliente c
JOIN
    conta co ON c.cliente_cod = co.cliente_cliente_cod
WHERE
    co.saldo > (SELECT AVG(saldo) FROM conta);

/*Ex 2 */

SELECT
    c.cliente_nome
FROM
    cliente c
JOIN
    conta co ON c.cliente_cod = co.cliente_cliente_cod
WHERE
    co.saldo = (SELECT MAX(saldo) FROM conta);

/*Ex 3 */

SELECT
    cidade
FROM
    cliente
GROUP BY
    cidade
HAVING
    COUNT(cliente_cod) > (SELECT AVG(COUNT(cliente_cod)) FROM cliente GROUP BY cidade);

/*Ex 4 Parte 2*/

SELECT
    cl.cliente_nome
FROM
    cliente cl
JOIN
    conta co ON cl.cliente_cod = co.cliente_cliente_cod
WHERE
    co.saldo IN (
        SELECT saldo FROM conta ORDER BY saldo DESC FETCH FIRST 10 ROWS ONLY
    );

/*Ex 5 */

SELECT
    cl.cliente_nome
FROM
    cliente cl
JOIN
    conta co ON cl.cliente_cod = co.cliente_cliente_cod
WHERE
    co.saldo < ALL (
        SELECT co2.saldo
        FROM conta co2
        JOIN cliente cl2 ON co2.cliente_cliente_cod = cl2.cliente_cod
        WHERE cl2.cidade = 'Niterói'
    );

/*Ex 6 */

SELECT
    cl.cliente_nome
FROM
    cliente cl
JOIN
    conta co ON cl.cliente_cod = co.cliente_cliente_cod
WHERE
    co.saldo BETWEEN (
        SELECT MIN(co2.saldo)
        FROM conta co2
        JOIN cliente cl2 ON co2.cliente_cliente_cod = cl2.cliente_cod
        WHERE cl2.cidade = 'Volta Redonda'
    ) AND (
        SELECT MAX(co2.saldo)
        FROM conta co2
        JOIN cliente cl2 ON co2.cliente_cliente_cod = cl2.cliente_cod
        WHERE cl2.cidade = 'Volta Redonda'
    );

/*Parte 3
Ex 7 */

SELECT
    c.cliente_nome
FROM
    cliente c
JOIN
    conta co1 ON c.cliente_cod = co1.cliente_cliente_cod
WHERE
    co1.saldo > (
        SELECT AVG(co2.saldo)
        FROM conta co2
        WHERE co2.agencia_agencia_cod = co1.agencia_agencia_cod
    );

/*Ex 8 */

SELECT
    cl1.cliente_nome,
    cl1.cidade
FROM
    cliente cl1
JOIN
    conta co1 ON cl1.cliente_cod = co1.cliente_cliente_cod
WHERE
    co1.saldo < (
        SELECT AVG(co2.saldo)
        FROM conta co2
        JOIN cliente cl2 ON co2.cliente_cliente_cod = cl2.cliente_cod
        WHERE cl2.cidade = cl1.cidade
    );

/*Parte 4
Ex 9 */

SELECT
    c.cliente_nome
FROM
    cliente c
WHERE
    EXISTS (
        SELECT 1
        FROM conta co
        WHERE co.cliente_cliente_cod = c.cliente_cod
    );

/*Ex 10 */

SELECT
    c.cliente_nome
FROM
    cliente c
WHERE
    NOT EXISTS (
        SELECT 1
        FROM conta co
        WHERE co.cliente_cliente_cod = c.cliente_cod
    );

/*Parte 5
Ex 11 */

WITH media_por_cidade AS (
    SELECT
        cl.cidade,
        AVG(co.saldo) AS media_saldo
    FROM
        cliente cl
    JOIN
        conta co ON cl.cliente_cod = co.cliente_cliente_cod
    GROUP BY
        cl.cidade
)
SELECT
    cl_final.cliente_nome
FROM
    cliente cl_final
JOIN
    conta co_final ON cl_final.cliente_cod = co_final.cliente_cliente_cod
JOIN
    media_por_cidade mpc ON cl_final.cidade = mpc.cidade
WHERE
    co_final.saldo > mpc.media_saldo;

