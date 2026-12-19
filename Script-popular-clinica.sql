-- 5 médicos
insert into medico(crm, nome, especialidade) values
('112233', 'dr. carlos almeida', 'clínica geral'),
('223344', 'dra. fernanda lima', 'cardiologia'),
('334455', 'dr. roberto souza', 'ortopedia'),
('445566', 'dra. juliana costa', 'dermatologia'),
('556677', 'dr. marcos pereira', 'pediatria');

-- 10 pacientes
insert into paciente(nome, cpf, telefone, data_nascimento) values
('ana beatriz santos', '11111111111', '11911111111', '1990-03-15'),
('bruno oliveira', '22222222222', '11922222222', '1985-07-22'),
('camila rocha', '33333333333', '21933333333', '2000-11-05'),
('diego martins', '44444444444', '21944444444', '1978-01-30'),
('eduarda ferreira', '55555555555', '31955555555', '1995-09-12'),
('felipe nogueira', '66666666666', '31966666666', '2010-05-18'),
('gabriela mendes', '77777777777', '41977777777', '1969-12-01'),
('henrique barbosa', '88888888888', '41988888888', '1988-04-27'),
('isabela cardoso', '99999999999', '51999999999', '2003-08-09'),
('joão pedro ribeiro', '12345678900', '51900000000', '1992-06-14');

-- 10 consultas (data, médico, paciente)
insert into consulta(data_consulta, fk_medico_codigo, fk_paciente_codigo) values
('2026-11-03', 1, 1),
('2026-11-05', 2, 2),
('2026-11-10', 3, 3),
('2026-11-12', 4, 4),
('2026-11-17', 5, 6),
('2026-11-19', 1, 5),
('2026-11-24', 2, 7),
('2026-12-01', 3, 8),
('2026-12-03', 4, 9),
('2026-12-07', 1, 10);

-- 5 exames
insert into exame(nome, valor) values
('hemograma completo', 45.00),
('glicemia em jejum', 25.00),
('raio-x de tórax', 120.00),
('eletrocardiograma', 80.00),
('ultrassom abdominal', 150.00);

-- 10 registros de exames realizados (paciente, exame, data)
insert into registro_exame_faz
(data_realizacao, data_resultado, status, fk_paciente_codigo, fk_exame_codigo) values
('2026-11-03', '2026-11-05', 'concluído', 1, 1),
('2026-11-05', '2026-11-06', 'pendente', 2, 4),
('2026-11-10', '2026-11-11', 'concluído', 3, 3),
('2026-11-12', '2026-11-12', 'pendente', 4, 2),
('2026-11-19', '2026-11-21', 'concluído', 5, 1),
('2026-11-24', '2026-11-25', 'pendente', 7, 4),
('2026-12-01', '2026-12-03', 'concluído', 8, 3),
('2026-12-03', '2026-12-08', 'concluído', 9, 5),
('2026-12-07', '2026-12-09', 'concluído', 10, 2),
('2026-12-10', '2026-12-25', 'pendente', 1, 5);

-- 5 procedimentos
insert into procedimento(nome, descricao, valor_padrao) values
('curativo', 'limpeza e troca de curativo simples', 50.00),
('sutura', 'sutura de ferimento com anestesia local', 120.00),
('nebulização', 'sessão de nebulização com medicação', 40.00),
('aplicação de injeção', 'aplicação de medicação injetável', 25.00),
('retirada de pontos', 'remoção de pontos de sutura', 60.00);

-- 10 procedimentos vinculados às consultas
-- valor_total = quantidade * valor_unitario * (1 - percentual_desconto / 100)
insert into gestao_consulta_realiza
(fk_consulta_codigo, fk_procedimento_codigo, qtd_procedimento, valor_unitario, perc_desconto, valor_total) values
(1, 1, 2, 50.00, 10, 90.00),
(2, 3, 1, 40.00, 0, 40.00),
(3, 2, 1, 120.00, 5, 114.00),
(4, 4, 3, 25.00, 0, 75.00),
(5, 5, 1, 60.00, 10, 54.00),
(6, 1, 1, 50.00, 0, 50.00),
(7, 3, 2, 40.00, 15, 68.00),
(8, 2, 2, 120.00, 10, 216.00),
(9, 4, 1, 25.00, 0, 25.00),
(10, 5, 2, 60.00, 5, 114.00);
