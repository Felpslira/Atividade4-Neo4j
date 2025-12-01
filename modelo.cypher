// LIMPAR O BANCO ANTES DE COMEÇAR
MATCH (n) DETACH DELETE n;

// 1. CRIAR AS ESPECIALIDADES
CREATE (ped:Especialidade {nome: "Pediatra"})
CREATE (oft:Especialidade {nome: "Oftalmologista"})
CREATE (car:Especialidade {nome: "Cardiologista"})

// 2. CRIAR HOSPITAIS
CREATE (h1:Hospital {nome: "Hospital Central"})
CREATE (h2:Hospital {nome: "Santa Casa"})
CREATE (h3:Hospital {nome: "Hospital Sul"})
CREATE (h4:Hospital {nome: "Hospital Norte"})
CREATE (h5:Hospital {nome: "Clínica Vida"})

// 3. CRIAR PLANOS DE SAÚDE
CREATE (p1:PlanoSaude {nome: "Saúde Total"})
CREATE (p2:PlanoSaude {nome: "Vida Plena"})
CREATE (p3:PlanoSaude {nome: "Bem Estar"})

// 4. CRIAR MÉDICOS E CONECTAR
CREATE (m1:Medico {nome: "Dr. Silva"})-[:TEM_ESPECIALIDADE]->(ped)
CREATE (m1)-[:ATENDE_NO]->(h1), (m1)-[:ATENDE_NO]->(h2), (m1)-[:ACEITA]->(p1)

CREATE (m2:Medico {nome: "Dra. Ana"})-[:TEM_ESPECIALIDADE]->(ped)
CREATE (m2)-[:ATENDE_NO]->(h2), (m2)-[:ACEITA]->(p2)

CREATE (m3:Medico {nome: "Dr. Roberto"})-[:TEM_ESPECIALIDADE]->(oft)
CREATE (m3)-[:ATENDE_NO]->(h3), (m3)-[:ACEITA]->(p1), (m3)-[:ACEITA]->(p3)

CREATE (m4:Medico {nome: "Dra. Carla"})-[:TEM_ESPECIALIDADE]->(oft)
CREATE (m4)-[:ATENDE_NO]->(h3), (m4)-[:ATENDE_NO]->(h4), (m4)-[:ACEITA]->(p2)

CREATE (m5:Medico {nome: "Dr. Paulo"})-[:TEM_ESPECIALIDADE]->(car)
CREATE (m5)-[:ATENDE_NO]->(h5), (m5)-[:ACEITA]->(p3)

CREATE (m6:Medico {nome: "Dra. Julia"})-[:TEM_ESPECIALIDADE]->(car)
CREATE (m6)-[:ATENDE_NO]->(h1), (m6)-[:ATENDE_NO]->(h5), (m6)-[:ACEITA]->(p1), (m6)-[:ACEITA]->(p2)

// 5. CRIAR PACIENTES
CREATE (pac1:Paciente {nome: "João"})-[:POSSUI_PLANO]->(p1)
CREATE (pac2:Paciente {nome: "Maria"})-[:POSSUI_PLANO]->(p2)
CREATE (pac3:Paciente {nome: "Carlos"})-[:POSSUI_PLANO]->(p3)
CREATE (pac4:Paciente {nome: "Fernanda"})-[:POSSUI_PLANO]->(p1)
CREATE (pac5:Paciente {nome: "Lucas"})-[:POSSUI_PLANO]->(p2)

// 6. CRIAR CONSULTAS (HISTÓRICO)
CREATE (pac1)-[:CONSULTOU {data: "2024-02-01"}]->(m1)
CREATE (pac1)-[:CONSULTOU {data: "2024-03-10"}]->(m3)
CREATE (pac2)-[:CONSULTOU {data: "2024-01-15"}]->(m2)
CREATE (pac2)-[:CONSULTOU {data: "2024-02-20"}]->(m4)
CREATE (pac3)-[:CONSULTOU {data: "2024-03-05"}]->(m5)
CREATE (pac4)-[:CONSULTOU {data: "2024-01-10"}]->(m6)
CREATE (pac4)-[:CONSULTOU {data: "2024-02-12"}]->(m1)
CREATE (pac5)-[:CONSULTOU {data: "2024-03-01"}]->(m2)
CREATE (pac5)-[:CONSULTOU {data: "2024-03-15"}]->(m6)
CREATE (pac3)-[:CONSULTOU {data: "2024-04-01"}]->(m5)