create database restaurante;
use restaurante;

-- ##############################
-- [ESSENCIAIS]
-- EMOJI: ✔️
-- drop database restaurante;
-- ##############################

-- ###########################################################################################################
-- [17/11] - FEITO!
-- fazer associativa no mesa x restaurante ✔️
-- fazer relatorio genecial com as tabelas (restaurante, cliente, reserva e mesa) obs: juntar tudo para fazer um relatorio, ou seja, criar outra view ✔️
-- arrumar o brmodelo novamente e ver o modelo logico sobre o brmodelo ✔
-- arrumar o Excel novamente para continuar codando a parte do dll ✔️
-- tratamento de erros a serem resolvidos (associação de tabelas e junções da tableas via Select/View) ✔️
-- ###########################################################################################################

-- ###########################################################################################################
-- [18/11] - FEITO!

-- Relatorios gerenciais e Views que foram feitas e arrumadas:

-- 1ª view: promocoes_ativas_vw; (ARRUMADO)! ✔️
-- 2ª view: cardapio_precos_vw; (ARRUMADO)! ✔️
-- 3ª view: pgmto_pedido_vw; (ARRUMADO)! ✔️
-- 4ª view: reserva_mesa_vw; (ARRUMADO)! ✔️
-- 5ª view: restaurante_usuario_vw; (ARRUMADO)! ✔️

-- Views com associativas que foram feitas e arrumadas: 

-- 1ª view:promocao_do_restaurante; (ARRUMADO)! ✔️
-- 2ª view:mesa_do_restaurante; (ARRUMADO)! ✔️
-- 3ª view:reserva_do_cliente; (ARRUMADO)! ✔️

-- fazer os procedures (3 em cada tabela) [passei pra o dia 19/11] ✔️
-- ###########################################################################################################

-- ###########################################################################################################
-- [19/11] - FEITO!

-- fazer os procedures (3 em cada tabela) ✔️
-- colocar os calls para mostrar os procedures [passei pra o dia 21/11] ✔️
-- Criar ao menos 3 indices para puxar os dados mais rapidos [passei pra o dia 21/11] ✔️
-- Fazer transação para pelo menos 1 tabela [passei pra o dia 21/11] ✔️
-- ###########################################################################################################

-- ###########################################################################################################
-- [21/11] - FEITO!

-- colocar os calls para mostrar os procedures ✔️
-- Criar ao menos 3 indices para puxar os dados mais rapidos ✔️
-- Fazer transação para pelo menos 1 tabela [passei pra o dia 22/11] ✔️
-- ###########################################################################################################

-- ###########################################################################################################
-- [22/11] - EM PROCESSO!

-- Fazer transação para pelo menos 1 tabela ✔️
-- Arrumar algumas coisas no codigo para deixar-lo "mais limpo"
-- e testar tudo para ter certeza de que nao está faltando nada
-- ###########################################################################################################

create table endereco(
id_endereco int auto_increment primary key not null,
cep varchar(255) not null,
complemento varchar(255),
numero int not null
);

create table restaurante(
nome varchar(255) not null,
telefone varchar(20) not null,
avaliacao char(1) not null check (avaliacao>= 0 and avaliacao<= 5),
id_restaurante int not null auto_increment unique,
estoque varchar(255)not null,
constraint pk_restaurante_id primary key(id_restaurante) 
);

create table promocao(
id_promocao int not null auto_increment,
nome_promocao varchar(100) not null,
desconto_percentual decimal(5,2) not null,
data_inicio date not null,
data_fim date not null,
constraint pk_promocao_id primary key(id_promocao)
);

create table promo_restaurante(
promo_id int not null,
restaurante_id int not null,
constraint promocao_id_FK foreign key(promo_id) references promocao(id_promocao)
on delete no action on update no action,
constraint restaurante_id_FK foreign key(restaurante_id) references restaurante(id_restaurante) 
on delete no action on update cascade
);

create table cardapio(
preco decimal(5,2) not null,
descricao text not null,
categoria varchar(255) not null check(categoria='Entradas' or categoria='Pratos principais' or categoria='Bebidas' or categoria='Sobremesa'),
restaurante_id int not null auto_increment unique,
constraint restaurante_fk_id_car foreign key(restaurante_id) references restaurante(id_restaurante)
on delete no action on update cascade
);

create table reserva(
id_reserva int not null auto_increment unique primary key,
dt_reserva date not null,
disponibilidade varchar(250) not null check (disponibilidade='Disponivel' or disponibilidade='Indisponivel'),
hr_reserva timestamp not null,
restaurante_id int not null,
constraint restaurante_fk_id_res foreign key(restaurante_id) references restaurante(id_restaurante)
on delete no action on update no action
);

create table mesa(
localizacao varchar(60) not null,
status varchar(150) not null check (status='Disponivel' or status='Indisponivel' or status='Reservada' or status='Manutenção'),
capacidade int not null check (capacidade<= 5),
quantidade int not null check (quantidade>= 1 and quantidade<= 150),
id_mesa int not null unique auto_increment,
constraint pk_id_mesa primary key(id_mesa)
);

create table pedido(
id_pedido int not null auto_increment unique,
valor_total decimal(6,2) not null,
forma_pgmto varchar(50) not null check (forma_pgmto='Dinheiro' or forma_pgmto='PIX' or forma_pgmto='Cartão de Credito' or forma_pgmto='Debito'),
dt_pedido date not null,
status varchar(150) not null check (status='Pronto' or status='Preparando' or status='Na Fila' or status='cancelado'),
detalhes_pedido varchar(300) not null,
constraint pk_id_pedido primary key(id_pedido)
);

create table usuario(
id_usuario int not null auto_increment unique,
email varchar(100),
telefone varchar(20) not null,
cpf varchar(11) not null,
nome varchar(255) not null,
pedido_id int not null,
reserva_id int not null,
constraint pk_usuario_id primary key(id_usuario), 
constraint reserva_fk_id foreign key(reserva_id) references reserva(id_reserva)
on delete no action on update cascade,
constraint pedido_fk_id foreign key(pedido_id) references pedido(id_pedido)
on delete no action on update cascade
);

create table mesa_restaurante(
id_mesa_fk int not null unique,
id_restaurante_fk int not null unique,
constraint fk_id_mesa foreign key(id_mesa_fk) references mesa(id_mesa),
constraint fk_id_restaurante foreign key(id_restaurante_fk) references restaurante(id_restaurante)
);

-- #######################################
-- OS INSERTS INTO DAS TABELAS
-- #######################################

insert into endereco (cep, complemento, numero) values
('12345-678', 'Próximo ao mercado', 354),
('23456-789', 'Edifício Commercial', 483),
('34567-890', 'Ao lado da praça', 1843),
('45678-901', 'Sobreloja', 385),
('56789-012', 'Fundos', 352),
('67890-123', 'Casa 1', 544),
('78901-234', 'Bloco B, Apt 102', 295),
('89012-345', 'Galpão Industrial', 435),
('90123-456', 'Loja 5', 194),
('01234-567', 'Shopping Center', 49);

insert into restaurante (nome, telefone, avaliacao, estoque) values
('Sabor Brasileiro', '(11) 1234-5678', '4', 'Estoque principal'),
('Pizza Prime', '(11) 2345-6789', '5', 'Estoque pizzas'),
('Churrascaria Gaúcha', '(11) 3456-7890', '5', 'Estoque carnes'),
('Sushi Master', '(11) 4567-8901', '4', 'Estoque peixes'),
('Cantina Italiana', '(11) 5678-9012', '3', 'Estoque massas'),
('Burger House', '(11) 6789-0123', '4', 'Estoque hambúrgueres'),
('Veggie Delight', '(11) 7890-1234', '4', 'Estoque vegetais'),
('Frutos do Mar', '(11) 8901-2345', '5', 'Estoque frutos do mar'),
('Comida Caseira', '(11) 9012-3456', '3', 'Estoque geral'),
('Doceria Sweet', '(11) 0123-4567', '5', 'Estoque doces');

insert into promocao (nome_promocao, desconto_percentual, data_inicio, data_fim) values
('Promoção de Inauguração', 20.00, '2025-01-01', '2025-01-31'),
('Happy Hour', 15.00, '2025-02-01', '2025-12-31'),
('Segunda da Carne', 25.00, '2025-03-01', '2025-12-31'),
('Quinta do Peixe', 30.00, '2025-04-01', '2025-12-31'),
('Fim de Semana Feliz', 10.00, '2025-05-01', '2025-12-31'),
('Aniversariante do Mês', 40.00, '2025-06-01', '2025-12-31'),
('Combo Família', 35.00, '2025-07-01', '2025-12-31'),
('Rodízio Promocional', 20.00, '2025-08-01', '2025-12-31'),
('Delivery Grátis', 15.00, '2025-09-01', '2025-12-31'),
('Black Friday', 50.00, '2025-11-01', '2025-11-30');

insert into promo_restaurante (promo_id, restaurante_id) values
(1, 1), (1, 2), (2, 3), (2, 4), (3, 5),
(3, 6), (4, 7), (4, 8), (5, 9), (5, 10),
(6, 1), (7, 2), (8, 3), (9, 4), (10, 5);

insert into cardapio (preco, descricao, categoria, restaurante_id) values
(25.90, 'Porção de batata frita com queijo e bacon', 'Entradas', 1),
(45.90, 'Pizza margherita grande', 'Pratos principais', 2),
(12.90, 'Suco natural de laranja 500ml', 'Bebidas', 3),
(18.90, 'Petit gateau com sorvete', 'Sobremesa', 4),
(32.90, 'Espaguete à carbonara', 'Pratos principais', 5),
(8.90, 'Água mineral sem gás 500ml', 'Bebidas', 6),
(15.90, 'Salada caesar com frango grelhado', 'Entradas', 7),
(89.90, 'Rodízio de carnes nobres', 'Pratos principais', 8),
(22.90, 'Feijoada completa', 'Pratos principais', 9),
(14.90, 'Brownie com calda de chocolate', 'Sobremesa', 10);

insert into reserva (dt_reserva, disponibilidade, hr_reserva, restaurante_id) values
('2025-03-15', 'Disponivel', '2025-03-15 19:00:00', 1),
('2025-03-16', 'Indisponivel', '2025-03-16 20:00:00', 2),
('2025-03-17', 'Disponivel', '2025-03-17 18:30:00', 3),
('2025-03-18', 'Indisponivel', '2025-03-18 21:00:00', 4),
('2025-03-19', 'Disponivel', '2025-03-19 19:30:00', 5),
('2025-03-20', 'Indisponivel', '2025-03-20 20:30:00', 6),
('2025-03-21', 'Disponivel', '2025-03-21 18:00:00', 7),
('2025-03-22', 'Indisponivel', '2025-03-22 22:00:00', 8),
('2025-03-23', 'Disponivel', '2025-03-23 19:00:00', 9),
('2025-03-24', 'Indisponivel', '2025-03-24 20:00:00', 10);

insert into mesa (localizacao, status, capacidade, quantidade) values
('Área interna', 'Disponivel', 4, 10),
('Área externa', 'Reservada', 2, 5),
('Varanda', 'Disponivel', 1, 8),
('Salão principal', 'Indisponivel', 4, 15),
('Área VIP', 'Manutenção', 4, 6),
('Terraço', 'Disponivel', 2, 4),
('Jardim', 'Reservada', 3, 3),
('Salão de eventos', 'Disponivel', 5, 2),
('Bar', 'Indisponivel', 2, 12),
('Área fumante', 'Disponivel', 4, 7);

insert into pedido (valor_total, forma_pgmto, dt_pedido, status, detalhes_pedido) values
(125.90, 'Cartão de Credito', '2025-03-10', 'Pronto', '2 pizzas grandes + refrigerante'),
(89.90, 'PIX', '2025-03-11', 'Preparando', 'Rodízio de carnes + sobremesa'),
(45.50, 'Dinheiro', '2025-03-12', 'Na Fila', 'Lanche vegano + suco'),
(156.80, 'Debito', '2025-03-13', 'Pronto', 'Combo família italiano'),
(78.30, 'Cartão de Credito', '2025-03-14', 'Preparando', 'Sushi variado + bebidas'),
(92.40, 'PIX', '2025-03-15', 'Na Fila', 'Churrasco completo'),
(34.90, 'Dinheiro', '2025-03-16', 'Pronto', 'Porção entrada + cerveja'),
(120.00, 'Debito', '2025-03-17', 'Preparando', 'Massas + vinho'),
(65.70, 'Cartão de Credito', '2025-03-18', 'Na Fila', 'Hambúrguer + batata'),
(43.20, 'PIX', '2025-03-19', 'Pronto', 'Doces + café');

insert into usuario (email, telefone, cpf, nome, pedido_id, reserva_id) values
('joao.silva@email.com', '(11) 98765-4321', '12345678901', 'João Silva', 1, 1),
('maria.oliveira@email.com', '(11) 97654-3210', '23456789012', 'Maria Oliveira', 2, 2),
('pedro.santos@email.com', '(11) 96543-2109', '34567890123', 'Pedro Santos', 3, 3),
('ana.pereira@email.com', '(11) 95432-1098', '45678901234', 'Ana Pereira', 4, 4),
('carlos.rodrigues@email.com', '(11) 94321-0987', '56789012345', 'Carlos Rodrigues', 5, 5),
('julia.fernandes@email.com', '(11) 93210-9876', '67890123456', 'Julia Fernandes', 6, 6),
('lucas.almeida@email.com', '(11) 92109-8765', '78901234567', 'Lucas Almeida', 7, 7),
('fernanda.costa@email.com', '(11) 91098-7654', '89012345678', 'Fernanda Costa', 8, 8),
('rafael.martins@email.com', '(11) 90987-6543', '90123456789', 'Rafael Martins', 9, 9),
('isabela.gomes@email.com', '(11) 89876-5432', '01234567890', 'Isabela Gomes', 10, 10);

insert into mesa_restaurante (id_mesa_fk, id_restaurante_fk) values
(1, 1), (2, 2), (3, 3), (4, 4), (5, 5), (6, 6), (7, 7), (9, 9), (10, 10);

create view reserva_do_cliente as 
select
r.nome as nome_restaurante, u.nome as cliente, u.telefone as telefone_cliente, res.dt_reserva, res.hr_reserva, res.disponibilidade, u.id_usuario, res.id_reserva
from usuario u
inner join reserva res on u.reserva_id = res.id_reserva
inner join restaurante r on res.restaurante_id = r.id_restaurante;

-- VIEW DA RESERVA DO CLIENTE
select * from reserva_do_cliente;

create view promocao_do_restaurante as
select p.nome_promocao, p.desconto_percentual, p.data_inicio, p.data_fim, r.nome as nome_restaurante, r.telefone, r.id_restaurante, p.id_promocao
from promocao p
inner join promo_restaurante pr on p.id_promocao = pr.promo_id
left join restaurante r on pr.restaurante_id = r.id_restaurante;

-- =====================================
-- VIEW DA PROMOÇÃO DO RESTAURANTE
-- =====================================

select * from promocao_do_restaurante;

create view mesa_do_restaurante as
select r.nome as nome_restaurante, m.localizacao, m.status, m.capacidade, m.quantidade, m.id_mesa, r.id_restaurante
from mesa m
inner join mesa_restaurante mr on m.id_mesa = mr.id_mesa_fk
inner join restaurante r on r.id_restaurante = mr.id_restaurante_fk;

-- VIEW DA MESA/RESTAURANTE
select * from mesa_do_restaurante;

create view restaurante_usuario_vw as
select u.nome as cliente, r.nome as restaurante, r.avaliacao, u.id_usuario as id_cliente, r.id_restaurante
from usuario u
inner join reserva res on u.reserva_id = res.id_reserva
inner join restaurante r on res.restaurante_id = r.id_restaurante
order by u.id_usuario;

-- VIEW DO RESTAURANTE / USUARIO
select * from restaurante_usuario_vw;

create view reserva_mesa_vw as
select res.dt_reserva, res.hr_reserva, res.disponibilidade, m.localizacao, m.status as status_mesa, m.capacidade, res.id_reserva, m.id_mesa
from reserva res
inner join restaurante r on res.restaurante_id = r.id_restaurante
inner join mesa_restaurante mr on r.id_restaurante = mr.id_restaurante_fk
inner join mesa m on mr.id_mesa_fk = m.id_mesa
order by res.dt_reserva asc;

-- VIEW DA RESERVA / MESA
select * from reserva_mesa_vw;

create view pgmto_pedido_vw as
select u.nome as cliente, p.forma_pgmto, p.valor_total, p.dt_pedido, p.status as status_pedido, p.id_pedido, u.id_usuario
from pedido p
inner join usuario u on p.id_pedido = u.pedido_id
order by p.dt_pedido asc;

-- VIEW DO PEDIDO / PAGAMENTO
select * from pgmto_pedido_vw;

create view cardapio_precos_vw as
select r.nome as restaurante, c.categoria, c.descricao as item, c.preco, c.restaurante_id
from cardapio c
inner join restaurante r on c.restaurante_id = r.id_restaurante
order by r.nome, c.categoria;

-- VIEW DO CARDAPIO / PREÇOS
select * from cardapio_precos_vw;

create view promocoes_ativas_vw as
select r.nome as restaurante, p.nome_promocao, p.desconto_percentual, p.data_inicio, p.data_fim
from promocao p
inner join promo_restaurante pr on p.id_promocao = pr.promo_id
inner join restaurante r on pr.restaurante_id = r.id_restaurante
where curdate() between p.data_inicio and p.data_fim
order by p.desconto_percentual asc;

-- VIEW DA PROMOÇÃO ATIVAS
select * from promocoes_ativas_vw;

-- ##############################
-- PROCEDURES DO ENDEREÇO ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_endereco(
    in p_cep varchar(255),
    in p_complemento varchar(255),
    in p_numero int
)
begin
    insert into endereco (cep, complemento, numero)
    values (p_cep, p_complemento, p_numero);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_endereco(
    in p_id_endereco int,
    in p_cep varchar(255),
    in p_complemento varchar(255),
    in p_numero int
)
begin
    update endereco 
    set cep = p_cep, complemento = p_complemento, numero = p_numero
    where id_endereco = p_id_endereco;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_endereco(in p_id_endereco int)
begin
    update endereco 
    set complemento = 'EXCLUIDO'
    where id_endereco = p_id_endereco;
end //

delimiter ;

-- ##############################
-- PROCEDURES DO RESTAURANTE ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_restaurante(
    in p_nome varchar(255),
    in p_telefone varchar(20),
    in p_avaliacao char(1),
    in p_estoque varchar(255)
)
begin
    insert into restaurante (nome, telefone, avaliacao, estoque)
    values (p_nome, p_telefone, p_avaliacao, p_estoque);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_restaurante(
    in p_id_restaurante int,
    in p_nome varchar(255),
    in p_telefone varchar(20),
    in p_avaliacao char(1),
    in p_estoque varchar(255)
)
begin
    update restaurante 
    set nome = p_nome, telefone = p_telefone, avaliacao = p_avaliacao, estoque = p_estoque
    where id_restaurante = p_id_restaurante;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_restaurante(in p_id_restaurante int)
begin
    update restaurante 
    set estoque = 'excluido'
    where id_restaurante = p_id_restaurante;
end //

delimiter ;

-- ##############################
-- PROCEDURES DA PROMOÇÃO ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_promocao(
    in p_nome_promocao varchar(100),
    in p_desconto_percentual decimal(5,2),
    in p_data_inicio date,
    in p_data_fim date
)
begin
    insert into promocao (nome_promocao, desconto_percentual, data_inicio, data_fim)
    values (p_nome_promocao, p_desconto_percentual, p_data_inicio, p_data_fim);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_promocao(
    in p_id_promocao int,
    in p_nome_promocao varchar(100),
    in p_desconto_percentual decimal(5,2),
    in p_data_inicio date,
    in p_data_fim date
)
begin
    update promocao 
    set nome_promocao = p_nome_promocao, desconto_percentual = p_desconto_percentual, 
        data_inicio = p_data_inicio, data_fim = p_data_fim
    where id_promocao = p_id_promocao;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_promocao(in p_id_promocao int)
begin
    update promocao 
    set nome_promocao = 'promoção excluida'
    where id_promocao = p_id_promocao;
end //

delimiter ;

-- ##############################
-- PROCEDURES DO CARDAPIO ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_cardapio(
    in p_preco decimal(5,2),
    in p_descricao text,
    in p_categoria varchar(255),
    in p_restaurante_id int
)
begin
    insert into cardapio (preco, descricao, categoria, restaurante_id)
    values (p_preco, p_descricao, p_categoria, p_restaurante_id);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_cardapio(
    in p_restaurante_id int,
    in p_preco decimal(5,2),
    in p_descricao text,
    in p_categoria varchar(255)
)
begin
    update cardapio 
    set preco = p_preco, descricao = p_descricao, categoria = p_categoria
    where restaurante_id = p_restaurante_id;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_cardapio(in p_restaurante_id int)
begin
    update cardapio 
    set descricao = 'item excluido'
    where restaurante_id = p_restaurante_id;
end //

delimiter ;

-- ##############################
-- PROCEDURES DA RESERVA ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_reserva(
    in p_dt_reserva date,
    in p_disponibilidade varchar(250),
    in p_hr_reserva timestamp,
    in p_restaurante_id int
)
begin
    insert into reserva (dt_reserva, disponibilidade, hr_reserva, restaurante_id)
    values (p_dt_reserva, p_disponibilidade, p_hr_reserva, p_restaurante_id);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_reserva(
    in p_id_reserva int,
    in p_dt_reserva date,
    in p_disponibilidade varchar(250),
    in p_hr_reserva timestamp
)
begin
    update reserva 
    set dt_reserva = p_dt_reserva, disponibilidade = p_disponibilidade, hr_reserva = p_hr_reserva
    where id_reserva = p_id_reserva;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_reserva(in p_id_reserva int)
begin
    update reserva 
    set disponibilidade = 'indisponivel'
    where id_reserva = p_id_reserva;
end //

delimiter ;

-- ##############################
-- PROCEDURES DA MESA ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_mesa(
    in p_localizacao varchar(60),
    in p_status varchar(150),
    in p_capacidade int,
    in p_quantidade int
)
begin
    insert into mesa (localizacao, status, capacidade, quantidade)
    values (p_localizacao, p_status, p_capacidade, p_quantidade);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_mesa(
    in p_id_mesa int,
    in p_localizacao varchar(60),
    in p_status varchar(150),
    in p_capacidade int,
    in p_quantidade int
)
begin
    update mesa 
    set localizacao = p_localizacao, status = p_status, capacidade = p_capacidade, quantidade = p_quantidade
    where id_mesa = p_id_mesa;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_mesa(in p_id_mesa int)
begin
    update mesa 
    set status = 'indisponivel'
    where id_mesa = p_id_mesa;
end //

delimiter ;

-- ##############################
-- PROCEDURES DO PEDIDO ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_pedido(
    in p_valor_total decimal(6,2),
    in p_forma_pgmto varchar(50),
    in p_dt_pedido date,
    in p_status varchar(150),
    in p_detalhes_pedido varchar(300)
)
begin
    insert into pedido (valor_total, forma_pgmto, dt_pedido, status, detalhes_pedido)
    values (p_valor_total, p_forma_pgmto, p_dt_pedido, p_status, p_detalhes_pedido);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_pedido(
    in p_id_pedido int,
    in p_valor_total decimal(6,2),
    in p_forma_pgmto varchar(50),
    in p_dt_pedido date,
    in p_status varchar(150),
    in p_detalhes_pedido varchar(300)
)
begin
    update pedido 
    set valor_total = p_valor_total, forma_pgmto = p_forma_pgmto, dt_pedido = p_dt_pedido, 
        status = p_status, detalhes_pedido = p_detalhes_pedido
    where id_pedido = p_id_pedido;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_pedido(in p_id_pedido int)
begin
    update pedido 
    set status = 'cancelado'
    where id_pedido = p_id_pedido;
end //

delimiter ;

-- ##############################
-- PROCEDURES DO USUARIO ↓
-- ##############################

delimiter //

-- Procedure de INSERT (inclusão)

create procedure sp_insert_usuario(
    in p_email varchar(100),
    in p_telefone varchar(20),
    in p_cpf varchar(11),
    in p_nome varchar(255),
    in p_pedido_id int,
    in p_reserva_id int
)
begin
    insert into usuario (email, telefone, cpf, nome, pedido_id, reserva_id)
    values (p_email, p_telefone, p_cpf, p_nome, p_pedido_id, p_reserva_id);
end //

-- Procedure de UPDATE (Atualização)

create procedure sp_update_usuario(
    in p_id_usuario int,
    in p_email varchar(100),
    in p_telefone varchar(20),
    in p_cpf varchar(11),
    in p_nome varchar(255)
)
begin
    update usuario 
    set email = p_email, telefone = p_telefone, cpf = p_cpf, nome = p_nome
    where id_usuario = p_id_usuario;
end //

-- Procedure de DELETE (exclusão logica)

create procedure sp_delete_logico_usuario(in p_id_usuario int)
begin
    update usuario 
    set nome = 'usuario_excluido'
    where id_usuario = p_id_usuario;
end //

delimiter ;


-- CALLS PARA ENDEREÇO
call sp_insert_endereco('11111-111', 'teste insert procedure', 999);
call sp_update_endereco(1, '00000-000', 'teste update procedure', 888);
call sp_delete_logico_endereco(2);

select * from endereco;

-- CALLS PARA RESTAURANTE
call sp_insert_restaurante('restaurante teste', '(11) 9999-9999', '4', 'estoque teste');
call sp_update_restaurante(1, 'sabor brasileiro atualizado', '(11) 1111-1111', '5', 'estoque atualizado');
call sp_delete_logico_restaurante(3);

select * from restaurante;

-- CALLS PARA PROMOÇÃO
call sp_insert_promocao('promoção teste', 15.00, '2025-12-01', '2025-12-31');
call sp_update_promocao(1, 'promoção atualizada', 25.00, '2025-01-01', '2025-01-31');
call sp_delete_logico_promocao(2);

select * from promocao;

-- CALLS PARA CARDAPIO
call sp_insert_cardapio(29.90, 'novo item teste', 'Entradas', 11);
call sp_update_cardapio(1, 39.90, 'item atualizado', 'Pratos principais');
call sp_delete_logico_cardapio(2);

select * from cardapio;

-- CALLS PARA RESERVA
call sp_insert_reserva('2025-12-25', 'Disponivel', '2025-12-25 20:00:00', 1);
call sp_update_reserva(1, '2025-12-26', 'Indisponivel', '2025-12-26 21:00:00');
call sp_delete_logico_reserva(2);

select * from reserva;

-- CALLS PARA MESA
call sp_insert_mesa('area teste', 'Disponivel', 4, 5);
call sp_update_mesa(1, 'area atualizada', 'Reservada', 2, 3);
call sp_delete_logico_mesa(2);

select * from mesa;

-- CALLS PARA PEDIDO
call sp_insert_pedido(99.99, 'PIX', '2025-12-25', 'Preparando', 'pedido teste procedure');
call sp_update_pedido(1, 149.99, 'Cartão de Credito', '2025-12-26', 'Pronto', 'pedido atualizado');
call sp_delete_logico_pedido(2);

select * from pedido;

call sp_insert_usuario('teste@email.com', '(11) 7777-7777', '99988877766', 'Usuario Teste', 11, 11);
call sp_update_usuario(1, 'joao.atualizado@email.com', '(11) 6666-6666', '12345678901', 'João Silva Atualizado');
call sp_delete_logico_usuario(2);

select * from usuario;

-- INDICES DO SQL

-- INDICE DO RESTAURANTE
create index idx_restaurante on restaurante(id_restaurante);
show index from restaurante;

-- INDICE DO USUARIO
create index idx_usuario on usuario(id_usuario);
show index from usuario;

-- INDICE DA RESERVA
create index idx_reserva on reserva(id_reserva);
show index from reserva;

-- ##############################
-- TRANSAÇÃO PEDIDO + USUARIO ↓
-- ##############################

start transaction;

insert into pedido (valor_total, forma_pgmto, dt_pedido, status, detalhes_pedido)
values (150.50, 'PIX', NOW(), 'Preparando', 'Pedido normal');

commit;  -- ou ROLLBACK se necessário