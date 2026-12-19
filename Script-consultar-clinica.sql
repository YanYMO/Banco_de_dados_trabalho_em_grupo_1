select c.codigo_consulta, c.data_consulta, m.nome as medico, p.nome as paciente,
       pr.nome as procedimento, cp.qtd_procedimento , cp.valor_total
from consulta c
inner join medico m on c.fk_medico_codigo = m.codigo_medico
inner join paciente p on c.fk_paciente_codigo = p.codigo_paciente
inner join gestao_consulta_realiza cp on c.codigo_consulta = cp.fk_consulta_codigo
inner join procedimento pr on cp.fk_procedimento_codigo = pr.codigo_procedimento;