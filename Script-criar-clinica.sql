create table medico (
	codigo_medico serial primary key,
    nome varchar(40) not null,
    crm varchar(6) not null,
    especialidade varchar(20) not null
);

create table paciente (
	codigo_paciente serial primary key,
    nome varchar(40) not null,
    telefone varchar(11),
    cpf varchar(11) not null,
    data_nascimento date not null
);

create table consulta (
    codigo_consulta serial primary key,
    data_consulta date not null,
    fk_medico_codigo int,
    foreign key (fk_medico_codigo) references medico (codigo_medico),
    fk_paciente_codigo int,
    foreign key (fk_paciente_codigo) references paciente (codigo_paciente)
);

create table exame (
    codigo_exame serial primary key,
    nome varchar(40) not null,
    valor double precision not null 
);

create table procedimento (
    codigo_procedimento serial primary key,
    nome varchar(40) not null,
    descricao text,
    valor_padrao double precision not null
);

create table registro_exame_faz (
	codigo serial primary key,
    data_realizacao date not null,
    data_resultado date not null,
    status varchar(20) not null,
    fk_paciente_codigo int not null,
    foreign key (fk_paciente_codigo) references paciente (codigo_paciente),
    fk_exame_codigo int not null,
    foreign key (fk_exame_codigo) references exame (codigo_exame)
);

create table gestao_consulta_realiza (
	codigo serial primary key,
    qtd_procedimento int not null,
    valor_unitario double precision not null,
    perc_desconto double precision not null,
    valor_total double precision not null,
    fk_procedimento_codigo int not null,
    foreign key (fk_procedimento_codigo) references procedimento (codigo_procedimento),
    fk_consulta_codigo int not null,
    foreign key (fk_consulta_codigo) references consulta (codigo_consulta)
);
