use controle_de_obras;

create table obras (
	id int auto_increment primary key,
    nome varchar(100) not null, 
    endereco varchar(120) not null,
    data_inicio date not null,
    valor_orcado decimal(10,2) not null check(valor_orcado > 0)
);

create table fornecedores (
	id int auto_increment primary key,
    nome varchar(100) not null,
    cnpj varchar(20) not null unique,
    telefone varchar(20) not null
);

create table despesas (
	id int auto_increment primary key,
    obra_id int not null,
    fornecedor_id int,
    data date not null,
    valor decimal(10,2) not null check(valor > 0),
    categoria enum('material', 'mao de obra', 'servico') not null,
    foreign key (obra_id) references obras(id) on delete restrict on update cascade,
    foreign key (fornecedor_id) references fornecedores(id) on delete restrict on update cascade
);