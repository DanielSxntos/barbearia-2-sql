use barbearia;

create table usuario (
    id_usuario int primary key auto_increment not null,
    nome_usuario varchar(100) not null,
    login varchar(50) not null unique,
    senha varchar(100) not null,
    cargo enum('funcionario', 'gerente', 'administrador') not null
);

create table cliente (
    id_cliente int primary key auto_increment not null,
    nome_cliente varchar(100) not null,
    telefone varchar(20) not null,
    email varchar(100),
    data_cadastro date not null
);

create table servico (
    id_servico int primary key auto_increment not null,
    nome_servico varchar(100) not null,
    preco float not null,
    descricao text
);

create table agendamento (
    id_agendamento int primary key auto_increment not null,
    id_cliente int not null,
    id_servico int not null,
    id_usuario int not null,
    data_hora datetime not null,
    foreign key (id_cliente) references cliente(id_cliente),
    foreign key (id_servico) references servico(id_servico),
    foreign key (id_usuario) references usuario(id_usuario)
);

create table produto (
    id_produto int primary key auto_increment not null,
    nome_produto varchar(100) not null,
    preco float not null,
    estoque int not null
);

create table equipamento (
    id_equipamento int primary key auto_increment not null,
    nome_equipamento varchar(100) not null,
    quantidade int not null
);
