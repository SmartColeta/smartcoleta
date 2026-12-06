-- Usuários do MySQL usados pelas aplicações.
-- Rode DEPOIS do tabelas_smartcoleta.sql, conectado como root (na VM: mysql -u root -p).
--
-- O host '%' aceita conexões de qualquer máquina. É necessário porque o site e a
-- redirecionada; para o MySQL, essas conexões não vêm de 'localhost'.

-- O CREATE USER IF NOT EXISTS não mexe num usuário que já existe; por isso o
-- ALTER USER logo depois garante a senha, mesmo que o usuário tenha sido criado
-- antes com outra senha.

-- Site (web-data-viz): consulta, insere e atualiza dados em todo o banco
-- smartcoleta, e pode criar tabelas (com chaves estrangeiras) e views.
-- Não tem DELETE nem DROP: não apaga registros, tabelas nem o banco.
-- O tabelas_smartcoleta.sql continua sendo executado pelo root.
CREATE USER IF NOT EXISTS 'user_data'@'%' IDENTIFIED BY 'Smartcoleta2026#';
ALTER USER 'user_data'@'%' IDENTIFIED BY 'Smartcoleta2026#';
GRANT CREATE, SELECT, INSERT, UPDATE, REFERENCES, CREATE VIEW
    ON smartcoleta.* TO 'user_data'@'%';

-- API do Arduino (dat-acqu-ino): só grava as leituras dos sensores
CREATE USER IF NOT EXISTS 'user_insert'@'%' IDENTIFIED BY 'Smartcoleta2026#';
ALTER USER 'user_insert'@'%' IDENTIFIED BY 'Smartcoleta2026#';
GRANT INSERT ON smartcoleta.leitura TO 'user_insert'@'%';

FLUSH PRIVILEGES;