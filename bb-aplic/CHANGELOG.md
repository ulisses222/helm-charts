# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html.

## [5.9.2] - 2025-03-13 [@f7002537](https://fontes.intranet.bb.com.br/f7002537)
## Alterado  
- Adiciona tratamento de outras variáveis de fallback
- Altera schema dos valores de fallback

## [5.9.1] - 2025-03-10 [@f7002537](https://fontes.intranet.bb.com.br/f7002537)
## Adicionado  
- Criação da definição `aplic.ingressTls`, que gera o campo tls. Se a variável `.Values.global.hostnameFallback` existir, será gerado um tls cujo campo hosts será setado para ela.  
## Alterado   
- Alteração do campo dns nos templates de ingress para utilizar a definição ``aplic.ingressTls``.  

## [5.9.0] - 2025-03-07 [@f7002537](https://fontes.intranet.bb.com.br/f7002537)
## Adicionado
- Adicionada a possibilidade de definir um hostname de fallback através da variável `.Values.global.hostnameFallback`, que será usada para fazer override no campo hostname dos ingresses.    
- REF: https://fontes.intranet.bb.com.br/psc/publico/paas-engenharia-construcao/-/issues/729  

## [5.8.39] - 2025-02-07 [@F8368354](https://fontes.intranet.bb.com.br/F8368354)
## Alteração
- Atendendo pedidos do time responsável pela oferta de gpu o campo gpu-core foi definido como atualizável, ao invés de manter fixo com o valor 10.

## [5.8.38] - 2025-01-21 [@F8368354](https://fontes.intranet.bb.com.br/F8368354)
## Fix
- Alteração da label ```release.k8s.bb.releaseEnv``` para ```release.k8s.bb.ambiente```.

## [5.8.37] - 2025-01-17 [@F8368354](https://fontes.intranet.bb.com.br/F8368354)
## Fix
- https://fontes.intranet.bb.com.br/psc/publico/atendimento/-/issues/10615

## [5.8.36] - 2025-01-17 [@F8368354](https://fontes.intranet.bb.com.br/F8368354)
## Modificado
- Incluída as labels ```release.k8s.bb.ambiente``` e ```release.k8s.bb.app-name``` em todos os objetos criados.

## [5.8.35] - 2024-06-20 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Modificado
- Altera ordem de condições de strategy.

## [5.8.34] - 2024-06-20 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Adicionado
- Altera padrão de nome das labels de operações curió.

## [5.8.33] - 2024-06-19 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Adicionado
- Adiciona RoleBinding iibspt06.
- REF: https://fontes.intranet.bb.com.br/psc/publico/paas-engenharia-construcao/-/issues/447

## [5.8.32] - 2024-06-18 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Modificado
- Altera variável `GPUDelayMax` para 90.

## [5.8.31] - 2024-06-18 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## fix
- Ignora variáveis de ambiente do curió que vêm de secrets.
- REF: https://fontes.intranet.bb.com.br/psc/publico/atendimento/-/issues/9242

## [5.8.30] - 2024-06-18 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Adicionado
- Adiciona operações do curió nas labels dos deployments.

## [5.8.29] - 2024-06-17 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Removido
- Remove labels das operações do curió.

## [5.8.28] - 2024-06-17 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Adicionado
- Adiciona operações IIB como metadados dos Deployments no BB Aplic.
- REF: https://fontes.intranet.bb.com.br/psc/publico/paas-engenharia-construcao/-/issues/448

## [5.8.27] - 2024-06-17 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Modificado
- Altera o valor padrão de alwaysRestartPod de false para true no values.yaml.

## [5.8.26] - 2024-06-06 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## fix
- Altera de 'deploymentCanario' para 'deployment' o objeto de strategy em deployment.yaml
- REF: https://fontes.intranet.bb.com.br/psc/publico/atendimento/-/issues/9077

## [5.8.25] - 2024-06-04 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Modificado
- Adiciona impressão do número randômico gerado no init-container.

## [5.8.20] - 2024-05-28 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Adicionado
- Adiciona tempo randômico no deployment-canario e deployment-controle.

## [5.8.19] - 2024-05-16 [@F7002537](https://fontes.intranet.bb.com.br/F7002537)
## Adicionado
- Adiciona tempo randômico na iniciação de pods que consomem GPU.

## [5.8.18] - 2024-04-26 [@F0499999](https://fontes.intranet.bb.com.br/F0499999)
## Modificado
- Ajustado o `accessMode` do persistenceVolume para `ReadWriteOnce` devido a objeto imutável.

## [5.8.17] - 2024-04-25 [@F2727208](https://fontes.intranet.bb.com.br/F2727208)
## Modificado
- Revisão label de backup e inclusão de opções no values: .Values.persistenceVolume.backupEnable e .Values.persistenceVolume.backupPolicy .

## [5.8.16] - 2024-04-23 [@F8368354](https://fontes.intranet.bb.com.br/F8368354)
## Adicionado
- Adicionada as features .values.global.defineAppCpuLimit e defineCurioCPULimit.

## [5.8.15] - 2024-04-11 [@F8368354](https://fontes.intranet.bb.com.br/F8368354)
## Adicionado
- Adicionada a possibilidade de redeploy automatizado a cada novo commit, independente do tipo de alteração do values.yaml

## [5.8.14] - 2024-04-11 [@F8368354](https://fontes.intranet.bb.com.br/F8368354)
## Adicionado
- Incluída a possibilidade de definição de securityContext.runAsUser para containers dos deployments regular e canário.

## [5.8.13] - 2024-03-20 [@F0499999](https://fontes.intranet.bb.com.br/f0499999)
## Modificado
- Atualização para Helm v3 (apiVersion: v2). [Issue 334](https://fontes.intranet.bb.com.br/psc/publico/paas-engenharia-construcao/-/issues/334)


## [5.8.12] - 2023-10-25 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Adicionado
- Variável `.global.enableHostNetwork` para habilitar hostNetworl. [Issue 257](https://fontes.intranet.bb.com.br/psc/publico/paas-engenharia-construcao/-/issues/257)


## [5.8.11] - 2023-10-24 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Adicionado
- Variável `.global.defineMemoryRequestMinimo` para definir request mínimo de memória


## [5.8.10] - 2023-10-19 [@F4352710](https://fontes.intranet.bb.com.br/f4352710)
## Adicionado
- Adicionado o parâmetro `global.affinity` e `global.tolerations` para possibilitar o override de `affinity` e `tolerations` no deployment. 
  - Ao ser habilitado, esses parâmetros removem qualquer outro `toleration`, `affinity` ou `nodeSelector` definidos.

## [5.8.9] - 2023-09-19 [@F4352710](https://fontes.intranet.bb.com.br/f4352710)
## Adicionado
- Adicionado o parâmetro ```storageClassName``` no objeto PVC no lugar da annotation ```volume.beta.kubernetes.io/storage-class```. 

## [5.8.8] - 2023-09-12 [@f8368354](https://fontes.intranet.bb.com.br/f8368354)
## fix
- permitida a customização do parâmetro ```pathType``` do ingress interno e externo. Caso não seja informado, assume o valor default ```Prefix```

## [5.8.7] - 2023-08-24 [@f8368354](https://fontes.intranet.bb.com.br/f8368354)
## fix
- Removida a label de versão do chart dos pods criados para evitar restart de pods quando do versionamento do chart.

## [5.8.6] - 2023-08-04 [@f8368354](https://fontes.intranet.bb.com.br/f8368354)

## fix
- Ajuste das labels que vão ser entregues no pod. Não estava indo a label chartName, necessária ao funcionamento da policy podLabelsAllow do OPA.


## [5.8.5] - 2023-08-01 [@F4352710](https://fontes.intranet.bb.com.br/f4352710)
## Modificado
- Define valor padrão de `persistenceVolume.accessMode` como `ReadWriteOnce`.

## [5.8.4] - 2023-07-25 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Modificado
- Ajuste das labels de matchlabel do deployment

## [5.8.3] - 2023-07-18 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Modificado
- Compatibilidade de values das versão 5.7 e 5.8 para o objeto ingress.
- Remoção da versão do chart na label do pod
- Inclusão da label `chart.release.k8s.bb/chartName: bb-aplic` para o controle do nome original do chart e policies

## [5.8.2] - 2023-06-23 [@F8368354](https://fontes.intranet.bb.com.br/f8368354)

## Adição de features
- Adicionadas as propriedades ```.global.desativaCPULimit``` e ```.global.defineCPURequestMinimo``` que permitem realizar o override via argocd.

## [5.8.1] - 2023-06-23 [@F2727208](https://fontes.intranet.bb.com.br/f2727208)

## Modificado
- Adicionado condicional para label de ingress-class `ingress.k8s.bb/class` nos templates de ingress a serem utilizadas no routeSelector do Openshift.

## [5.8.0] - 2023-05-19 [@F4352710](https://fontes.intranet.bb.com.br/f4352710)

## Modificado
- Atualização da API de HPA para `autoscaling/v2` quando disponível no cluster.
- Access Mode do PVC agora é `ReadWriteMany` por padrão e pode ser alterado no values.
- Limitação de tamanho do nome do initContainer nos deployments.
- Objeto ingress passa a ser o networkv1 como padrão. Pode ser feito o override a partir da variável .Values.global.overrideIngress
- Verifica se servicePort do ingress é inteiro ou string, para utilizar o parametro correto em cada caso: `service.port.name` ou `service.port.number`

## Removido
- Removida variável `acessoProxy` por não ser mais necessário usar nodeSelector para o proxy

## [5.7.22] - 2023-04-26 [@F5829253](https://fontes.intranet.bb.com.br/F5829253)

## Modificado
- Atualização de repositório do chart na documentação

## [5.7.21] - 2023-04-03 [@F8368354](https://fontes.intranet.bb.com.br/8368354)

## Modificado
- inclui a possibilidade de uso de priorityClass nos deployment. Essa config. não ficará exposta no values.yaml e serve apenas para permitir à operação atuar em situações de crise.

## [5.7.0] - 2022-02-16 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

## Modificado
- Alterações dos valores padrão dos resources
- Atualização do `apiVersion: networking.k8s.io/v1` dos objetos `Ingress` e seus devidos ajustes

## [5.6.1] - 2022-02-08 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

> **Não utilizar essa versão, utilizar a 5.7.0^**

## [5.6.0] - 2021-05-07 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

## Adicionado
- Atributos `volumes` e `volumeMounts` no sidecar curió com o objetivo de montar volumes no container


## [5.5.2] - 2021-03-10 [@F2634446](https://fontes.intranet.bb.com.br/f2634446)

## Corrigido
- Atualizado o service para receber tambem as labels setadas no servicemonitor se houver.

## [5.5.1] - 2021-03-10 [@F4352710](https://fontes.intranet.bb.com.br/f4352710)

## Modificado
- Atualizado o `apiVersion` dos objetos Ingress para `networking.k8s.io/v1beta1` no lugar de `networking.k8s.io/v1`, nos arquivos template/ingress.yaml e template/ingressExterno.yaml.

## [5.5.0] - 2021-03-05 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

> **Não utilizar essa versão, utilizar a 5.5.1**

## Adicionado
- Atributo `deploymentCanario.deploymentControle` para utilização opcional do deployment controle.

## Modificado
- Atualizado o `apiVersion` dos objetos Ingress para `networking.k8s.io/v1`, nos arquivos template/ingress.yaml e template/ingressExterno.yaml


## [5.4.2] - 2021-02-08 [@F8368354](https://fontes.intranet.bb.com.br/f8368354)

## Adicionado
- Adicionada a possibilidade de override utilizando os parametros especiais psc... a partir de releases da sigla WLS. Feito para viabilizar casos de exceção e temporários do time web da Gesit.


## [5.4.1] - 2020-12-17 [@F3165955](https://fontes.intranet.bb.com.br/f3165955)

## Adicionado
- Atributo `serviceMonitor.sampleLimit` para limitação da quantidade de samples possíveis de serem coletadas no servicemonitor, por scrap.

## [5.4.0] - 2020-12-11 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

## Removido
- Atributo `processamentoGPUcore` para indicar a quantidade de vcuda-core de GPU. Agora o recurso `tencent.com/vcuda-core` foi fixado em 10, ou seja, 10% de uma GPU.

## Adicionado
- O atributo `tencent.com/vcuda-core-limit` como annotation de todos os deployments para projetos com GPU. Esse atributo é o limite percentual de processamento de vcuda-core para uma GPU. Para projetos no ambiente de produção, que comecem com `prd-` será definido o valor de 90, para os ambientes de desenvolvimento e homologação, o atributo será definido com o valor de 50.


## [5.3.9] - 2020-12-08 [@F1694838](https://fontes.intranet.bb.com.br/f1694838)

## Modificado
- Atributo `multEnv` para utilização de deploy entre ambientes. Correção da sigla e projeto de deploy.

## [5.3.8] - 2020-12-03 [@F1694838](https://fontes.intranet.bb.com.br/f1694838)

## Adicionado
- Atributo `multEnv` para utilização de deploy entre ambientes.

## [5.3.7] - 2020-12-02 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

## Adicionado
- Atributo `processamentoGPUcore` para indicar a quantidade de vcuda-core de GPU

## [5.3.6] - 2020-11-10 [@F0751469](https://fontes.intranet.bb.com.br/f0751469)

## Atualizado
- Retirada labels como texto fixo do targetLabels e incluida as apliclabels do helpers
- Inclusão das labels especificadas no serviceMonitor do values.yaml no targetLabels do template service-monitor.yaml

## [5.3.5] - 2020-10-28 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

## Atualizado
- Atualização dos recursos de utilização de GPU

## [5.3.4] - 2020-10-09 [@F1694838](https://fontes.intranet.bb.com.br/f1694838)

## Atualizado
- Atualizado o Curió para a versão `0.5.1`.


## [5.3.3] - 2020-09-16 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)

## Adicionado
- Atributo `processamentoGPUmem` no values.yaml para setar a quantidade de memória de gpu a ser utilizada.

## Modificado
- Utilização do plugin gpushare para compartilhamento de gpu nos nodes. Removido o resource `nvidia.com/gpu` e inserido o `aliyun.com/gpu-mem` nos templates de deployment.


## [5.3.2] - 2020-08-17 [@F8368354](https://fontes.intranet.bb.com.br/f8368354)

## Modificado
- Comentado o item "rollingUpdate", "rollingUpdate.maxSurge" e "rollingUpdate.maxUnavailable" da definição de Strategy do Deployment. Como estavam disponíveis no values.default, não era possível definir **Recreate** como strategy, dava erro na geração do manifesto. (_Deployment.apps

    _"des-big-extracao-biometrica-regular" is invalid: spec.strategy.rollingUpdate: Forbidden: may not be specified when strategy `type` is 'Recreate'_


## [5.3.1] - 2020-07-21 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Adicionado
- Inclusão da feature de `projetoPiloto`. Se o atributo for setado como `true`, o projeto carregará a imagem base da aplicação. Ex. Caso o nome da release for wbb-api-piloto e se `projetoPiloto: true`, o projeto irá carregar a imagem `wbb-api`.
## Modificado
- Atualização da versão do curió para a 0.3.2 e possibilidade de sobrescrever os valores de livenessProbe e readinessProbe

## [5.3.0] - 2020-06-02 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Adicionado
- Inserido opção de utilização da feature `processamentoGPU` no values.yaml
- Inclusão de labels extra nos objetos de deployment `extraLabels`

## [5.2.1] - 2020-05-11 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Adicionado
- Variavel `aplic.priorityClass` para ser utilizada spec de deployment em caso de utilização de features
- NodeSelector `feature.node.k8s.bb/<feature>` para quando for setado utilizado features como avx e nas
- Utilização do nodeSelector padrão `papel.node.k8s.bb/worker:true`
- Variável `processamentoAVX` com valor default `false` para informar se a aplicação necessidade da feature de CPU AVX.
- Variável `acessoProxy` com valor default `false` para informar se a aplicação depende do proxy corporativo.
## Removido
- Função `validarLimite` do `_helpers.tpl` não estava sem utilizada

## [5.1.2] - 2019-11-16 [@F8368354](https://fontes.intranet.bb.com.br/f8368354)
## Modificado
- ```values.yaml```: reorganização para deixar mais simples e legível.
- ```values.yaml```: retirado opção de quarentena. Funcionalidade ainda existe, mas não está mais exposta no values.yaml.
- Atualizado apiVersion dos deployments e hpa, não altera a experiência do usuário. As versões anteriores estão sendo depreciadas pelo kubernetes 1.16.

## Adicionado
- Label que indica nome e versão do chart, não afera a experiência do usuário, mas permite melhor gestão de configuração.
- Definido ```revisionHistoryLimit: 10``` para Deployment regular e 0 para deployment canário e controle. Esse valor indica o total de ReplicaSets que serão mantidos no namespace.


## Fix
- Remoção da opção ```initContainer.volumes[]``` já que não se define **volumes** para initcontainer, mas apenas **volumeMounts**.
- Inclusão dos annotations de conectividade nos deployments de canário e controle.


## [5.1.1] - 2019-11-05 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Modificado
- Atualização da documentação no ```README.md```

## Fix
- corrigida a inversão nos parâmetros entre canário e controle.

## [5.1.0] - 2019-11-01 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Adicionado
- Informação de conectividade necessária para a aplicação
- Inserção de targetLabels no service monitor

## [5.0.0] - 2019-10-29 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
## Adicionado
- Incluído resources.request.cpu, resources.request.memory e resources.limit.cpu resources.limit.memory dos containers
- Regra de validação de resources, caso limit seja menor que o request, o limit será setado com 10% do valor do request.
- Opção de ```quarentena``` para isolar a aplicação, schedulando-a somente em nós específicos de quarentena
- Inclusão de deployment controle ao ativar o canário.

## Modificado
- Aumentado resource default por container (app e sidecar) [Issue #5](https://fontes.intranet.bb.com.br/psc/publico/psc_chart-bb-aplic/issues/5)
- Quando hpa ativado, remover a definição de replicas do deployment.

### Removido
- Template de HPA para o deployment canário [Issue #7](https://fontes.intranet.bb.com.br/psc/publico/psc_chart-bb-aplic/issues/7)


## [4.1.1] - 2019-10-02 [@F5829253](https://fontes.intranet.bb.com.br/f5829253)
### Adicionado
- Criado labels em todos os objetos de template


## [4.1.0] - 2019-10-2 [@f1694838](https://fontes.intranet.bb.com.br/f1694838)
### Adicionado
- Criado as labels release.k8s.bb/deploy, release.k8s.bb/sigla, release.k8s.bb/project, release.k8s.bb/name para melhorar a identificação das releases.

### Modificado
- As imagens do deployments e deployments Canario estão fixadas para serem as mesmas do nome do projetos.
- O registry do BB está fixado para docker.binarios.intranet.bb.com.br


## [4.0.2] - 2019-09-13 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Adicionado
- Documentação das configurações de Service Monitor
- Documentação das configurações de Persistence Volume
- Documentação das configurações de Ingress e Ingress Externo

### Modificado
- Ajustes nos valores default do service monitor

## [4.0.1] - 2019-09-10 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Modificado
- Definido como `false` o valor default para habilitar o sidecar Corió
- Alterados os recursos default do Curió
- Alterado a forma como definir recursos para os deployments. Basta informar os valores de CPU e memória.

## [3.0.0] - 2019-09-06 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Adicionado
 - Opção para inserção do container do [Curió](https://wiki.nuvem.bb.com.br/equipes-cloud/iib-container/curio) como sidecar.

### Modificado
 - Alterado a opção de multiplos containers no mesmo deploy, agora permitido somente um container por deploy.

### Removido
 - Serviço e objeto de cronjob. Será criado um novo chart para habilitar jobs.


## [2.2.2] - 2019-08-27 [@f8368354](https://gitlab.intranet.bb.com.br/f8368354)
### Modificado
 - ```values.yaml``` - removido opção de affinity. Essas políticas passaram a ser definidas de forma padrão pelo BB Aplic.

## [2.2.1] - 2019-08-27 [@f8368354](https://gitlab.intranet.bb.com.br/f8368354)
### Corrigido
 - Ícone BB para apresentar no catalogo.

## [2.2.0] - 2019-08-27 [@f8368354](https://gitlab.intranet.bb.com.br/f8368354)
### Adicionado
 - Possibilidade de publicar o chart no catálogo corporativo via ```Chart.yaml``` que informa.
 - Ícone BB para apresentar no catalogo.

## [2.1.0] - 2019-08-27 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Modificado
 - Alteração dos valores de hpa para dentro do deployment. Agora cada deploy (regular e o canário) possuem suas próprias configurações de autoscale.


## [2.0.0] - 2019-08-22 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Adicionado
 - Criação do objeto ```deployment-canario.yaml``` para possibilidade de um deploy canário
 - Atributo ```deploymentCanario``` para informações do deploy canário
 - Configuração política padrão de distribuição homogênea de pods no cluster

### Modificado
 - Possibilidade de lista de containers no mesmo pod de deploy (principal e sidecars)
 - O atributo ```serviceMonitor.namespace``` foi substituido para ```serviceMonitor.monitorNamespace``` sem alterar a experiência do usuário.

### Removido
 - Criação de rbac para acesso de service account em outro namespace
 - Opção de "podAffinity" e "podAntiAffinity" por questões de segurança

### Corrigido
 - Corrigido o valor default no "service.enable:false" no arquivo ```values.yaml```

## [1.4.0] - 2019-08-16 [@f4352710](https://gitlab.intranet.bb.com.br/f4352710)
### Adicionado
 - ```values.yaml``` - Incluído **envFrom** ([k8s-docs](https://kubernetes.io/docs/tasks/configure-pod-container/configure-pod-configmap/)) na definição do **Deployment**, funcionalidade sem valor definido por default.
 Permite ao desenvolvedor importar de uma vez todas as chaves contidas em um **Secret** ou **ConfigMap** como variáveis de ambiente no container.

## [1.3.0] - 2019-08-14 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Modificado
 - Habilitar ou desabilitar o objeto Service

### Adicionado
 - ```templates/service.yaml``` - Inserido a opção de desabilitar o service
 - ```templates/configmaps.yaml``` - Opção de criar confimaps


## [1.2.2] - 2019-08-08 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Adicionado
 - ```templates/ingressExterno.yaml``` - Template de objeto ingres para acesso externo

## [1.2.1] - 2019-08-05 [@f8368354](https://gitlab.intranet.bb.com.br/f8368354)
### Adicionado
 - ```values.yaml``` - Definido como comentado o spec Strategy no deployment.
 - ```templates/secret-bbcerts.yaml``` removido.

## [1.2.0] - 2019-08-05 [@f1694838](https://gitlab.intranet.bb.com.br/f194838)
### Adicionado
 - ```values.yaml``` - Incluído **Pod affinity e  podAntiAffinity** ([k8s-docs](https://kubernetes.io/docs/concepts/configuration/assign-pod-node/#affinity-and-anti-affinity)) na definição do **Deployment**, funcinalidade fica comentada (desabilitada) por default.
 - ```values.yaml``` - Incluído **externalTrafficPolicy**  ([k8s-docs](https://kubernetes.io/docs/tutorials/services/source-ip/)) na definição do **Service**, funcinalidade fica comentada (desabilitada) por default.

## [1.1.0] - 2019-07-11 [@f8368354](https://gitlab.intranet.bb.com.br/f8368354)
### Adicionado
 - ```values.yaml``` - Incluído **Liveness** e **Readiness** Probes ([k8s-docs](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-probes/)) na definição do **Deployment**, ambos ficam comentados (desabilitados) por default.
 - ```values.yaml``` - Incluído opção de definição de Deployment Strategy ([k8s-docs](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#strategy)). Permite que o desenvolvedor escolha entre as opções **Recreate** e **Rolling Update** (default).

### Modificado
 - ```values.yaml``` - Definido valor default do deployment.enable = false
 - ```values.yaml``` - Definido valor default do ingress.enable = false

## [1.0.1] - 2019-07-11 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Removido
 - Arquivo de secret ```templates/secret-bbcerts.yaml``` com os certificados do banco.
 - Opções de ```volumes``` e ```volumeMounts``` mapeando o secret de certificado

### Modificado
- Ajuste do spec do template do cronjob para ```toYaml```


## [0.5.2] - 2019-07-08 [@f5829253](https://gitlab.intranet.bb.com.br/f5829253)
### Adicionado
 - Arquivo de secret ```templates/secret-bbcerts.yaml``` com os certificados do banco.

### Modificado
 - Inserido no arquivo ```templates/deployment.yaml``` o mapeado da secret de certificados nos atributos ```volumes``` e ```volumeMounts```.

## [0.5.1] - 2019-06-26
### Adicionado
 - Diretiva de session affinity do service estava fazendo com o que o Argocd indica-se des-sincronia. Deixado comentado por Default.

## [0.5.0] - 2019-06-26
### Adicionado
 - Inclusão de sidecar

## [0.4.1] - 2019-06-20
### Modificado
 - Definição de hostAlias como comentário

## [0.4.0] - 2019-06-20
### Adicionado
- CHANGELOG [@f8368354](https://gitlab.intranet.bb.com.br/f8368354).
- Deployment spec ```hostAliases``` para possibilitar a customização tipo /etc/hosts no container na app
- Service spec ```sessionAffinity``` para possibilitar ativar ```session stick```, afinidade entre o pod e o IP Client.

## [0.3.2] - 03-06-2019
### Corrigido
- Correção identação do ```ingress.yaml``` por [@f5829253](https://gitlab.intranet.bb.com.br/f5829253).

