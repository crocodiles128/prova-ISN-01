Respostas Questões Teoricas

Resposta Q1.
    Cada comando RUN usado separadamente, gera uma nova camada imutave o que gasta espaço do cache; cada um tem suas vantagens, se usarmos && qualquer alteração, ele tem que reexecutar tudo; já o / reaproveita o chache mesmo que fique gerando varias camadas e seus caches (que são por camada) o que resulta em uma imagem maior;
    o docker history ele permite ver lista tamanho e qual comando gerou cada layer existente no projeto, usamos esse comando quando estamos otimizando, para ver os RUN independentes usados, ver o tamanho das layers etc
    o .dockerignore, serve para que o docker ignore algum(ns) arquivos, seja para segurança, ou para não enviar arquivos repetidos ou desnecessários. em resumo, dockerignore é para segurança e otimização da build



Resposta Q2.
    As redes padrões do docker, são utilizadas para hambientes de teste, pois em toda reinicialização seus endereços mudam e com isso, uma comunicação deve ser re-pensada quando se vai ligar novamente; já s bridges customizadas, tem resolução de DNS por padrão, então você pode comunicar com o container somente com o "nome" dele


Resposta Q3.
    Infraestrutura como código no contexto do docker, é basicamente você no lugar de manualmente criar tudo, fazer isso em código detal forma a conseguir exportar esse código e rodar ele em outro lugar para que tudo que você fez seja replicado, assim, se quisermos um container com configurações expecificas, basta rodar a imagem dele e não ter que criar do 0 e ir configurando coisa por coisa. o YAML é onde informamos todosos comandos que devemos rodar ao criar o container, assim não dependemos de ficar lembrando comandos, e nem perder tempo rodando um a um; sobre as vantegens em desenvolvimento, tudo pode ser passado / auditado no git, e pode ser facilmente rodado quando temos o arquivo ("docker-compose up" apenas)


COMANDOS:

### NA MINHA MAQUINA DEVE-SE COLOCAR sudo ANTES DE TODO COMANDOS (preferencia minha)

# Build da imagem
docker build -t app_prova .

# Subir ambiente com docker-compose
docker-compose up -d

# Listar containers ativos
docker ps

# Filtrar PID do container do Redis
docker inspect -f '{{.State.Pid}}' app_cache_db_1

# Parar containers
docker-compose down

# Remover containers, redes e volumes
docker rm -f <(ID do container do redis)>
docker-compose down -v --rmi all

# Limpeza total do ambiente Docker
docker system prune -a --volumes -f
