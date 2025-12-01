// 1. Listar médicos de uma especialidade (Ex: Cardiologista)
MATCH (m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade {nome: "Cardiologista"})
RETURN m.nome;

// 2. Médicos que aceitam determinado plano (Ex: Saúde Total)
MATCH (m:Medico)-[:ACEITA]->(p:PlanoSaude {nome: "Saúde Total"})
RETURN m.nome;

// 3. Listar hospitais e os médicos que atendem neles
MATCH (m:Medico)-[:ATENDE_NO]->(h:Hospital)
RETURN h.nome, collect(m.nome);

// 4. Obter todas as consultas de um paciente (Ex: João)
MATCH (p:Paciente {nome: "João"})-[r:CONSULTOU]->(m:Medico)
RETURN p.nome, r.data, m.nome;

// 5. Listar especialidades disponíveis em um hospital (Ex: Hospital Central)
MATCH (h:Hospital {nome: "Hospital Central"})<-[:ATENDE_NO]-(m:Medico)-[:TEM_ESPECIALIDADE]->(e:Especialidade)
RETURN DISTINCT e.nome;

// 6. Médicos que atendem ao plano de um paciente (Ex: Maria)
MATCH (p:Paciente {nome: "Maria"})-[:POSSUI_PLANO]->(plano)<-[:ACEITA]-(m:Medico)
RETURN m.nome AS Medico_Disponivel;

// 7. Total de consultas por médico
MATCH (m:Medico)<-[r:CONSULTOU]-(p:Paciente)
RETURN m.nome, count(r) AS Total_Consultas;