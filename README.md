# Banco de Dados - Clínica

Projeto de modelagem e implementação de um banco de dados para uma clínica.

## Modelos

### Modelo conceitual

![Modelo conceitual da clínica](<Captura de tela 2026-12-19 112337.png>)

### Modelo lógico

![Modelo lógico da clínica](<Captura de tela 2026-12-19 112513.png>)

## Estrutura

O banco registra médicos, pacientes, consultas, exames, procedimentos e os registros realizados pela clínica.

- `medico`: cadastro dos profissionais e suas especialidades.
- `paciente`: dados básicos dos pacientes.
- `consulta`: relacionamento entre médicos e pacientes.
- `exame`: tipos de exames e seus valores.
- `procedimento`: procedimentos disponíveis e seus valores padrões.
- `registro_exame_faz`: exames realizados pelos pacientes.
- `gestao_consulta_realiza`: procedimentos realizados em consultas.

## Arquivos

- `Script-criar-clinica.sql`: cria as tabelas do banco.
- `Script-popular-clinica.sql`: insere dados de exemplo.
- `Script-consultar-clinica.sql`: consulta consultas, médicos, pacientes e procedimentos.
- `Modelo Conceitual Clinica.brM3`: arquivo do modelo conceitual.
- `Modelo Lógico Clinica.brM3`: arquivo do modelo lógico.