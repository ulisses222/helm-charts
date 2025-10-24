# BB Aplic

O BB Aplic é o chart template padrão de aplicações em container do Banco do Brasil. Funcionando como um paas, ele possui os seguintes elementos kubernetes:

- Ingress Interno e Externo
- Service
- Deployment (Regular, Canário e Controle)
- Horizontal Pod Autoscale
- Service Monitor
- Persistent Volume
- Config Maps

## CHANGELOG

Acesse o [CHANGELOG](https://fontes.intranet.bb.com.br/psc/publico/psc_chart-bb-aplic/blob/master/CHANGELOG.md) para ter registro de todas as principais alterações feitas no projeto.

## Configuração

Como o bb-aplic é um chart template, ele deve ser utilizado como dependencia nos chart dummy específicos de cada aplicação. No arquivo `requirements.yaml`, incluir o bb-aplic como dependencia da aplicação.

```
## Aplicações em produção
dependencies:
  - name: bb-aplic
    version: ~5.8.0
    repository: https://charts-repo.nuvem.bb.com.br/prd/bb/catalogo

## Aplicações em homologação e desenvolvimento
dependencies:
  - name: bb-aplic
    version: ~5.8.0
    repository: https://charts-repo.nuvem.bb.com.br/pre-prd/bb/catalogo
```

Já no arquivo `values.yaml` do chart da aplicação, inserir as configurações do bb-aplic, atentando-se para a identação. As configurações do bb-aplic podem ser copiadas do [values.yaml](https://fontes.intranet.bb.com.br/psc/publico/psc_chart-bb-aplic/blob/master/values.yaml) default.
```
bb-aplic:
    <configurações do chart do bb-aplic>
```

### Projeto Piloto
Atributo que seta se o projeto é um projeto piloto ou não. Caso seja um piloto, a imagem a ser carregada será a da aplicação base. Ex. Caso o nome do projeto git de release seja wbb-api-piloto e se `projetoPiloto: true`, o projeto irá carregar a imagem `wbb-api` no objeto de deployment.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `projetoPiloto`                             | Seta o projeto como um projeto de piloto                                                         | `false`                                              |

# Projeto MultEnv
Essa opção deve ser habilitada no caso de utilizar o projeto em um ambiente diferente do inicialmente criado pela oferta de namespace. Definir a variável como `true` quando estiver migrado o namespace para uma cluster diferente (pela oferta de Migração AdHoc do portal) no qual o deploy foi construído. Ex: deploy des-psc-teste rodando em um cluster diferente do que o de desenvolvimento.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `multEnv`                             | Seta o projeto como multEnv                                                         | `false`   


### Conectividade
Informações de conectividade que a aplicação deve ter.

```
conectividade:
  - nome: api-xpto                # Nome da conectividade
    # Lista de destinos que a aplicação deve ter acesso
    destino:
      - url: api.xpto.bb.com.br   # URL ou ip de destino
        protocolo: tcp            # Protocolo (TCP ou UDP)
        porta:                    # Lista de portas
          - 443
      - url: 127.0.0.1
        protocolo: tcp
        porta:
          - 80
  - nome: ldap-des
    destino:
      - url: ldp0pb1.bb.com.br
        protocolo: tcp
        porta:
          - 636
```
### Service (https://kubernetes.io/docs/concepts/services-networking/service/)

A tabela abaixo lista os parâmetros de configuração do objeto Service e seus valores default.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `service.enable`                             | Habilita a criação do objeto service                                                         | `false`                                              |
| `service.type`                               | Tipo do service (ClusterIP, NodePort, LoadBalancer ou ExternalName)                          | `ClusterIP`                                          |
| `service.ports`                              | Mapeamento de portas para os pods                                                            | `[]`                                                 |

### Curió (https://wiki.nuvem.bb.com.br/equipes-cloud/iib-container/curio)
A tabela abaixo lista os parâmetros de configuração do Curió e seus valores default.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `curio.enable`                               | Habilita o Curió como sidecar                                                                | `false`                                              |
| `curio.tag`                                  | Versão do container do Curió (verifique por novas versões em [Documentação Curió](https://fontes.intranet.bb.com.br/iib/publico/iib-container/iib-curio/iib-curio/-/wikis/home))                               | `0.5.1`                                              |
| `curio.environments`                         | Exposição de variáveis de ambiente                                                           | `[]`                                                 |
| `curio.resources.requests.cpu`                        | Recurso de CPU em millicores/millicpu (m)                                                    | `350m`                                               |
| `curio.resources.requests.memory`                     | Recurso de memória em megabyte (MiB)                                                         | `500Mi`                                              |
| `curio.resources.limits.cpu`                        | Recurso de CPU em millicores/millicpu (m)                                                    | `700m`                                               |
| `curio.resources.limits.memory`                     | Recurso de memória em megabyte (MiB)                                                         | `1000Mi`                                              |

### Service Monitor (https://github.com/coreos/prometheus-operator/blob/master/Documentation/user-guides/getting-started.md)
A tabela abaixo lista os parâmetros de configuração do objeto Service Monitor e seus valores default.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `serviceMonitor.enable`                      | Habilita o objeto service monitor                                                            | `false`                                              |
| `serviceMonitor.monitorNamespace`            | Namespace de monitoração, caso o prometheus esteja fora do namespace da aplicação            | ``                                                   |
| `serviceMonitor.labels`                      | Label que faz a correspondencia entre o prometheus e o service monitor. Ex. sigla: bba       | `[]`                                                 |
| `serviceMonitor.endpoints`                   | Endpoints do serviço a ser monitorado                                                        | `[]`                                                 |
| `serviceMonitor.sampleLimit`                 | Número limite de samples a ser aceito por scrap                                                        | `40000`                                                 |

### Persistente Volume (https://kubernetes.io/docs/concepts/storage/persistent-volumes/)
A tabela abaixo lista os parâmetros de configuração do objeto Persistence Volume e seus valores default.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `persistenceVolume.enable`                   | Habilita a utilização de volume para o projeto                                               | `false`                                              |
| `persistenceVolume.persistentVolumeClaim`    | Nome do objeto PVC a ser criado                                                              | ``                                                   |
| `persistenceVolume.storageClass`             | Storageclass a ser utilizado para provisionar o volume                                       | ``                                                   |
| `persistenceVolume.storageSize`              | Tamanho do volume a ser criado                                                               | `1Gi`                                                |

### Ingress (https://kubernetes.io/docs/concepts/services-networking/ingress/)
A tabela abaixo lista os parâmetros de configuração do objeto Ingress e seus valores default.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `ingress.enable`                   		   | Habilita a utilização de ingress                                                             | `false`                                              |
| `ingress.hostname`    					   | DNS a ser utilizado pela aplicação. Caso seja definida a variável `.Values.global.hostnameFallback`, essa será usada.                                                            | ``                                                   |
| `ingress.path`    					   | Path padrão do host a ser acessado                                                           | `/`                                                   |
| `ingress.servicePort`                        | Porta de serviço a ser redirecionada. Deve ser a porta exposta pelo Service                  | `80`                                                 |
| `ingress.annotations`              		   | Anotações de configurações para o ingress                                                    | `kubernetes.io/ingress.class: nginx, nginx.ingress.kubernetes.io/proxy-connect-timeout: "30",  nginx.ingress.kubernetes.io/proxy-read-timeout: "1800", nginx.ingress.kubernetes.io/proxy-send-timeout: "1800"`                                                |
| `ingress.paths`                              | Mapear diferentes paths para a aplicação. Caso não informado, será criado um path único para o service                  | `[]`                                                 |
| `ingress.tls`                                | Incluir configurações para conexão segura HTTPS no ingress, informando uma secret que possuia a chave privada e o certificado. Caso seja definida a variável `.Values.global.hostnameFallback`, será utilizado ela como úncio valor do campo hosts, que é um array.                  | `[]`                                                 |

### Ingress Externo (https://kubernetes.io/docs/concepts/services-networking/ingress/)

Acesso Externo à aplicação. Para a aplicação ter acesso externo, é necessário habilitar e configurar o ingress externo e informar a equipe BB Cloud para liberação da URL no DNS externo.

Obs. Para acesso externo, não deve ser alterado o annotation `kubernetes.io/ingress.class: nginx-externo`.

A tabela abaixo lista os parâmetros de configuração do objeto Ingress e seus valores default.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `ingressExterno.enable`                   		   | Habilita a utilização de ingress                                                             | `false`                                              |
| `ingressExterno.hostname`    					   | DNS a ser utilizado pela aplicação. Caso seja definida a variável `.Values.global.hostnameFallback`, essa será usada.                                                           | ``                                                   |
| `ingressExterno.path`    					   | Path padrão do host a ser acessado                                                           | `/`                                                   |
| `ingressExterno.servicePort`                        | Porta de serviço a ser redirecionada. Deve ser a porta exposta pelo Service                  | `80`                                                 |
| `ingressExterno.annotations`              		   | Anotações de configurações para o ingress                                                    | `kubernetes.io/ingress.class: nginx-externo, nginx.ingress.kubernetes.io/proxy-connect-timeout: "30",  nginx.ingress.kubernetes.io/proxy-read-timeout: "1800", nginx.ingress.kubernetes.io/proxy-send-timeout: "1800"`                                                |
| `ingressExterno.paths`                              | Mapear diferentes paths para a aplicação. Caso não informado, será criado um path único para o service                  | `[]`                                                 |
| `ingressExterno.tls`                                | Incluir configurações para conexão segura HTTPS no ingress, informando uma secret que possuia a chave privada e o certificado                  | `[]`                                                 |

### Features

Funcionalidades utilizadas pela aplicação

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `processamentoAVX`                           | Habilita a funcionalidade CPU AVX                                                            | `false`

#### Processamento GPU
Para utilizar o recurso de GPU, alguns conceitos devem ser definidos.

| Recurso                                       | Descrição
| --------------------------------------------- | --------------------------------------------------------------------------------------------
| `tencent.com/vcuda-memory`                    | Requisição de quantidade de memória da GPU, sendo `1 vcuda-memory = 256MiB`
| `tencent.com/vcuda-core`                      | Requisição de quantidade de processamento da GPU. O valor é fixo em `10` e não pode ser alterado pelo desenvolvedor. O valor 10 representa 10% de processamento de uma GPU.
| `tencent.com/vcuda-core-limit`                | Limite de processamento de GPU. Apesar do valor de request do `tencent.com/vcuda-core` ser fixo em 10, a aplicação pode consumir até o valor limite, se disponível. O valor é fixo em `90` para o ambiente de produção e `50` para desenvolvimento e homologação.


Atributos disponíveis para preenchimento no `values.yaml`.

| Parâmetro                                    | Descrição                                                                                    | Default                                              |
| -------------------------------------------- | -------------------------------------------------------------------------------------------- | ---------------------------------------------------- |
| `processamentoGPU`                           | Habilita a funcionalidade GPU                                                            | `false`
| `processamentoGPUmem`                           | Quantidade de memória de GPU em vcuda-memory.                                                            | `3`



### Deployment (https://kubernetes.io/docs/concepts/workloads/controllers/deployment/)
A tabela abaixo lista os parâmetros de configuração do objeto Deployment e seus valores default.

`Em construção.`

### Variáveis de fallback
```yaml
global:
  fallbackOptions:
    hostname: xyz-fallback.sigla.desenv.bb.com.br 
    ingressClassInterno: nginx-interno 
    ingressClassExterno: nginx-externo 
```
