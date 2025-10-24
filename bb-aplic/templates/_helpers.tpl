
{{/* vim: set filetype=mustache: */}}

{{/*
Expand the name of the chart.
*/}}

{{- define "aplic.itsmLabels" -}}
{{- $releaseLabelsPrefix := "release.k8s.bb" -}}
{{ printf "%s.%s: %s" $releaseLabelsPrefix "appName" (include "aplic.appName" . |quote) }}
{{ printf "%s.%s: %s" $releaseLabelsPrefix "ambiente" (include "aplic.releaseEnv" . |quote) }}
{{- end -}}

{{- define "aplic.appName" -}}
{{- $appName :=  include "aplic.image" . -}}
{{- if and .Values.global .Values.global.appName -}}
  {{- $appName = .Values.global.appName -}}
{{- end -}}
{{- printf "%s" $appName }}
{{- end -}}

{{- define "aplic.releaseEnv" -}}
{{/*define o valor da label releaseEnv. O padrão é receber esse valor via override Global. Mas
na falta desse,como o caso mais comum é que o ambiente de release seja o mesmo do ambiente do cluster, esse valor é aproveitado.
Essa relação só não é verdade em caso de multienv. Nesse caso, obrigatóriamente o valor deverá vir via override. */}}
{{- $releaseEnv :=  "" -}}
{{- if and .Values.global .Values.global.releaseEnv -}}
  {{- $releaseEnv = .Values.global.releaseEnv -}}
{{- else -}}
  {{- if and .Values.global .Values.global.clusterEnv (not .Values.multEnv) -}}
  {{- $releaseEnv = .Values.global.clusterEnv -}}
  {{- end -}}
{{- end -}}
{{- printf "%s" $releaseEnv }}
{{- end -}}

{{- define "aplic.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "aplic.releaseName" -}}
{{- default .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "aplic.image" -}}
{{- if .Values.projetoPiloto -}}
{{- default .Release.Namespace | replace "-piloto" "" -}}
{{- else -}}
{{- if .Values.multEnv -}}
{{- default .Release.Name | trimPrefix "des-" | trimPrefix "hml-" | trimPrefix "prd-" -}}
{{- else -}}
{{- default .Release.Namespace -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{- define "aplic.sigla" -}}
{{- if .Values.multEnv -}}
{{- default (split "-" (include "aplic.image" .))._0 -}}
{{- else -}}
{{- default (split "-" .Release.Namespace)._0 -}}
{{- end -}}
{{- end -}}

{{- define "aplic.project" -}}
{{- if .Values.multEnv -}}
{{- default .Release.Name -}}
{{- else -}}
{{- default .Release.Namespace -}}
{{- end -}}
{{- end -}}

{{/*
Variáveis de do values.yaml que estão ocultas mas podem ser definidas pelo time da sigla psc.

pscImagemCurio: aaaaaCURIO
pscImagemApp: asdasdasd:0.1.7
pscImagemAppCanario: asdasdasd:0.1.9
pscImagemInit: busybox:0.1.4
pscImagemInitCanario: busybox:0.1.5
pscQuarentena: false

No Argocd para fazer overide:

  helm:
    valueFiles:
      - values.yaml
    parameters:
      - name: <CHART_NAME>.pscImagemApp
        value: 'paulbouwer/hello-kubernetes:1.5'
      - name: <CHART_NAME>.pscImagemAppCanario
        value: 'paulbouwer/hello-kubernetes:1.5'
      - name: <CHART_NAME>.pscImagemInit
        value: 'busybox:1.31.1'

*/}}


{{- define "aplic.registry.default" -}}
{{- default "docker.binarios.intranet.bb.com.br" -}}
{{- end -}}

{{- define "aplic.imagem.app" -}}
{{- $sigla := default (include "aplic.sigla" .) -}}
{{- $reg := (include "aplic.registry.default" .) -}}
{{- $tag := .Values.deployment.containers.tag -}}
{{- $imagem := printf "%s/bb/%s/%s:%s" $reg $sigla (include "aplic.image" .) $tag -}}
{{- if or (eq $sigla "psc") (eq $sigla "wls") -}}
{{- default $imagem .Values.pscImagemApp -}}
{{- else -}}
{{- default $imagem -}}
{{- end -}}
{{- end -}}

{{- define "aplic.imagem.appCanario" -}}
{{- $sigla := default (include "aplic.sigla" .) -}}
{{- $reg := (include "aplic.registry.default" .) -}}
{{- $tag := .Values.deploymentCanario.containers.tag -}}
{{- $imagem := printf "%s/bb/%s/%s:%s" $reg $sigla (include "aplic.image" .) $tag -}}
{{- if or (eq $sigla "psc") (eq $sigla "wls") -}}
{{- default $imagem .Values.pscImagemAppCanario -}}
{{- else -}}
{{- default $imagem -}}
{{- end -}}
{{- end -}}

{{- define "aplic.imagem.curio" -}}
{{- $sigla := default (include "aplic.sigla" .) -}}
{{- $reg := (include "aplic.registry.default" .) -}}
{{- $imagem := printf "%s/bb/iib/iib-curio:%s" $reg .Values.curio.tag -}}
{{- if or (eq $sigla "psc") (eq $sigla "wls") -}}
{{- default $imagem .Values.pscImagemCurio -}}
{{- else -}}
{{- default $imagem -}}
{{- end -}}
{{- end -}}

{{- define "aplic.imagem.init" -}}
{{- $sigla := default (include "aplic.sigla" .) -}}
{{- $reg := (include "aplic.registry.default" .) -}}
{{- $imagem := printf "%s/%s:%s" $reg .Values.deployment.initContainer.image .Values.deployment.initContainer.tag -}}
{{- if or (eq $sigla "psc") (eq $sigla "wls") -}}
{{- default $imagem .Values.pscImagemInit -}}
{{- else -}}
{{- default $imagem -}}
{{- end -}}
{{- end -}}

{{- define "aplic.imagem.initCanario" -}}
{{- $sigla := default (include "aplic.sigla" .) -}}
{{- $reg := (include "aplic.registry.default" .) -}}
{{- $imagem := printf "%s/%s:%s" $reg .Values.deploymentCanario.initContainer.image .Values.deploymentCanario.initContainer.tag -}}
{{- if or (eq $sigla "psc") (eq $sigla "wls") -}}
{{- default $imagem .Values.pscImagemInitCanario -}}
{{- else -}}
{{- default $imagem -}}
{{- end -}}
{{- end -}}

{{- define "aplic.service" -}}
{{- default .Release.Service | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "aplic.fullname" -}}
{{- if .Values.fullnameOverride -}}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- $name := default .Chart.Name .Values.nameOverride -}}
{{- if contains $name .Release.Name -}}
{{- .Release.Name | trunc 63 | trimSuffix "-" -}}
{{- else -}}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" -}}
{{- end -}}
{{- end -}}
{{- end -}}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "aplic.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{- define "calcularLimite" -}}
{{- $valor := index . "valor" | replace "m" "" | replace "Mi" "" -}}
{{- $percentual := index . "percentual" -}}
{{- $tmp1 := mul $valor $percentual -}}
{{- $tmp2 := div $tmp1 100 -}}
{{- $tmp2 | add $valor -}}
{{- end -}}

{{- define "aplic.labels.pod" -}}
{{ include "aplic.labels.withoutChartVersion" . }}
{{- end -}}

{{- define "aplic.labels" -}}
{{ include "aplic.labels.withoutChartVersion" . }}
chart.release.k8s.bb/version: {{.Chart.Version}}
{{- end -}}

{{- define "aplic.labels.withoutChartVersion" -}}
{{ include "aplic.selector.matchlabels" . }}
{{ include "aplic.itsmLabels" . }}
chart.release.k8s.bb/chartName: bb-aplic
chart.release.k8s.bb/name: {{.Chart.Name}}
{{- end -}}

{{- define "aplic.selector.matchlabels" -}}
app: {{ include "aplic.name" . }}
release: {{ .Release.Name }}
{{ include "aplic.labels.release" . }}
{{- end -}}

{{- define "aplic.labels.release" -}}
release.k8s.bb/name: {{ .Release.Name }}
release.k8s.bb/project: {{ include "aplic.project" . }}
release.k8s.bb/sigla: {{ include "aplic.sigla" . }}
{{- end -}}

{{- define "aplic.priorityClass" -}}
{{/*
Primeira parte, possibilita o override de priorityClass.
Caso esse override não seja configurado, faz as verificações
anteriores para verificar a necessidade de override por causa do
uso de features.
*/}}
  {{- $chartOverride := false -}}
  {{- $overridePriorityClass := false -}}
  {{- if .Values.global }}
    {{- $chartOverride = true -}}
    {{- if .Values.global.overridePriorityClass }}
      {{- $overridePriorityClass = true -}}
    {{- end }}
  {{- end }}
  {{- $saida := and $chartOverride $overridePriorityClass }}
  {{- if $saida}}
    {{- printf "%s" .Values.global.overridePriorityClass -}}
  {{- else}}
    
    {{- if or .Values.persistenceVolume.enable .Values.processamentoAVX -}}
      {{- "psc-features-bb-aplic" -}}
    {{- else -}}
      {{- false -}}
    {{- end -}}

  {{- end }}
{{- end -}}

{{/*
Regra para o limit de vcuda-core em projetos gpu
*/}}
{{- define "aplic.vcuda-core-limit" -}}
{{- if contains "prd" .Release.Name -}}
{{- default 10 .Values.processamentoGPUCorePercent -}}
{{- else -}}
{{- default 10 .Values.processamentoGPUCorePercent -}}
{{- end -}}
{{- end -}}

{{- define "aplic.chartOverrideIngress" -}}
  {{- $overrideIngress := false -}}
  {{- $chartOverride := false -}}
  {{- if .Values.global }}
    {{- $chartOverride = true -}}
    {{- if .Values.global.overrideIngress }}
      {{- $overrideIngress = true -}}
    {{- end }}
  {{- end }}
  {{- $saida := and $chartOverride $overrideIngress }}
  {{- printf "%s" ($saida | ternary "1" "0") -}}
{{- end }}

{{/*
aplic.desativaCPULimit

Descrição: Remove a definição de resource.cpu.limits de todos pods, em todo os deployments.

Obs.: Deverá ser revisto o resourceQuota e limitRange no namespace para permitir que pods
sem cpu.limits definidos consigam subir.
*/}}

{{- define "aplic.desativaCPULimit" -}}
  {{- if .Values.global -}}
    {{- printf "%s" (default "false" (.Values.global.desativaCPULimit | toString)) -}}
  {{- else -}}
    {{- printf "%s" "false" -}}  
  {{- end -}}
{{- end -}}

{{/*
aplic.defineCPURequestMinimo

Descrição: Definição do valor mínimo para cpu.request para todos os pods, de todos os deployments.
*/}}
{{- define "aplic.defineCPURequestMinimo" -}}
  {{- if .Values.global -}}
      {{- if .Values.global.defineCPURequestMinimo}}
        {{- printf "%s" .Values.global.defineCPURequestMinimo  -}}
      {{- end -}}
  {{- end -}}
{{- end -}}

{{/*
aplic.defineMemoryRequestMinimo

Descrição: Definição do valor mínimo para memory.request para todos os pods, de todos os deployments.
*/}}

{{- define "aplic.defineMemoryRequestMinimo" -}}
  {{- if .Values.global -}}
      {{- if .Values.global.defineMemoryRequestMinimo}}
        {{- printf "%s" .Values.global.defineMemoryRequestMinimo  -}}
      {{- end -}}
  {{- end -}}
{{- end -}}


{{/*
aplic.enableHostNetwork

Descrição: Habilitar network
*/}}

{{- define "aplic.enableHostNetwork" -}}
  {{- if .Values.global -}}
      {{- if .Values.global -}}
        {{- printf "%s" (default "false" (.Values.global.enableHostNetwork | toString)) -}}
      {{- else -}}
        {{- printf "%s" "false" -}}  
      {{- end -}}
  {{- end -}}
{{- end -}}

{{/*
aplic.defineAppCPULimit

Descrição: Define CPU Limit do container da applicação.

Obs.: defineCPULimit não é aplicado nos deployments se a feature desativaCPULimit estiver habilitada.
*/}}

{{- define "aplic.defineAppCPULimit" -}}
  {{- if .Values.global -}}
      {{- if .Values.global.defineAppCPULimit}}
        {{- printf "%s" .Values.global.defineAppCPULimit  -}}
      {{- end -}}
  {{- end -}}
{{- end -}}

{{/*
aplic.defineCurioCPULimit

Descrição: Define CPU Limit do container da applicação.

Obs.: defineCPULimit não é aplicado nos deployments se a feature desativaCPULimit estiver habilitada.
*/}}

{{- define "aplic.defineCurioCPULimit" -}}
  {{- if .Values.global -}}
      {{- if .Values.global.defineCurioCPULimit}}
        {{- printf "%s" .Values.global.defineCurioCPULimit  -}}
      {{- end -}}
  {{- end -}}
{{- end -}}


{{/*
aplic.GPUDelayMin

Descrição: Define delay mínimo do Init container dos pods que usam GPU.
*/}}
{{- define "aplic.GPUDelayMin" -}}
  {{- $GPUDelayMin := 5 -}}
  {{- if .Values.global }}
    {{- if .Values.global.GPUDelayMin }}
      {{- $GPUDelayMin = .Values.global.GPUDelayMin -}}
    {{- end }}
  {{- end }}
  {{- default $GPUDelayMin -}}
{{- end -}}

{{/*
aplic.GPUDelayMax

Descrição: Define delay máximo do Init container dos pods que usam GPU.
*/}}
{{- define "aplic.GPUDelayMax" -}}
  {{- $GPUDelayMax := 90 -}}
  {{- if .Values.global }}
    {{- if .Values.global.GPUDelayMax }}
      {{- $GPUDelayMax = .Values.global.GPUDelayMax -}}
    {{- end }}
  {{- end }}
  {{- default $GPUDelayMax -}}
{{- end -}}

{{/*
aplic.desativaDelayRandomico

Descrição: Desabilita a função de delay nos pods com GPU.
*/}}

{{- define "aplic.desativaDelayRandomico" -}}
  {{- $desativaDelayRandomico := true -}}
  {{- if .Values.processamentoGPU }}
    {{- $desativaDelayRandomico = false -}}
  {{- end }}
  {{- if .Values.global }}
    {{- if .Values.global.desativaDelayRandomico }}
      {{- $desativaDelayRandomico = .Values.global.desativaDelayRandomico -}}
    {{- end }}
  {{- end }}
  {{- default $desativaDelayRandomico -}}
{{- end -}}

{{/*
gerarComandoNumeroRandomico

Descrição: Gera o comando de número randômico entre MIN e MAX.
*/}}
{{- define "gerarComandoNumeroRandomico" -}}
{{ $GPUDelayMin := include "aplic.GPUDelayMin" . }}
{{ $GPUDelayMax := include "aplic.GPUDelayMax" . }}
MIN_VAL={{ $GPUDelayMin }};
MAX_VAL={{ $GPUDelayMax }};
RN=$(((RANDOM % (MAX_VAL - MIN_VAL + 1)) + MIN_VAL));
echo \"A aplicação será iniciada em $RN segundos.\";
sleep $RN;
{{- end -}}

{{/*
aplic.nomeVariavelEhCurioOperation

Descrição: Retorna verdadeiro se o nome da variável de ambiente passada for de operação.
*/}}
{{- define "aplic.nomeVariavelEhCurioOperation" -}}
{{- if or (eq .name "CURIO_OP_PROVEDOR") (eq .name "CURIO_OP_CONSUMIDOR") (eq .name "CURIO_OP_PUBLICADOR") (eq .name "CURIO_OP_SUBSCRITOR") }}
{{- true -}}
{{- else -}}
{{- false -}}
{{- end -}}
{{- end -}}

{{/*
aplic.labelsOperacoesCurio

Descrição: lista das variáveis de ambiente do curio.

release.k8s.bb/{{ index $fields "_1" | lower }}:{{ index $fields "_2" }}: "true"
release.k8s.bb/curio{{ index $fields "_1" }}: {{ index $fields "_2" }}
release.k8s.bb/{{ index $fields "_1" | lower }}_{{ index $fields "_2" }}: "true"
release.k8s.bb/{{ index $fields "_1" | lower }}: {{ index $fields "_2" }}
*/}}
{{- define "aplic.labelsOperacoesCurio" -}}
{{- if .Values.curio.environments }}
{{- range $name, $value := .Values.curio.environments }}
{{- if and (eq (include "aplic.nomeVariavelEhCurioOperation" (dict "name" .name)) "true") .value -}}
{{- $tipo_operacao := printf "%s." ((index (split "_" .name) "_2") | lower) -}}
{{- if not $tipo_operacao -}}
{{- $tipo_operacao := "" -}}
{{- end -}}
{{- range $op := (split "|" .value) }}
{{- if $op }}
{{- $fields := (split ":" $op) }}
    {{ $tipo_operacao }}iib.k8s.bb/{{ index $fields "_1" | lower }}_{{ index $fields "_2" | trim }}: "true"
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end -}}

{{/*
aplic.annotationsOperacoesCurioJson

Descrição: variáveis de operações do curió em formato Json.
*/}}
{{- define "aplic.annotationsOperacoesCurioJson" -}}
{{- if .Values.curio.environments -}}
{{- $operacoesCurioFinal := dict -}}
{{- range $name, $value := .Values.curio.environments -}}
{{- $LISTA_OPERACOES := list -}}
{{- if and (eq (include "aplic.nomeVariavelEhCurioOperation" (dict "name" .name)) "true") .value -}}
{{- range $op := (split "|" .value) -}}
{{- $fields := (split ":" $op) -}}
{{ $OP_DESCRIPTION := printf "%s:%s" (index $fields "_1" | lower) (index $fields "_2" | trim) -}}
{{- if (ne $OP_DESCRIPTION ":") -}}
{{ $LISTA_OPERACOES = append $LISTA_OPERACOES $OP_DESCRIPTION -}}
{{- end -}}
{{- end -}}
{{- $operacoesCurioItem := dict .name $LISTA_OPERACOES -}}
{{- $operacoesCurioFinal = merge $operacoesCurioItem $operacoesCurioFinal -}}
{{- end -}}
{{- end -}}
{{- toJson $operacoesCurioFinal | toYaml -}}
{{- end -}}
{{- end -}}

{{/*
dnsingress.pegaVariavelFallback

Retorna uma variável de fallback

(@TODO): unificar com a mesma definição do chart dnsingress
*/}}
{{- define "aplic.pegaVariavelFallback" -}}
{{- $nome := .nome -}}
{{- $value := "" -}}

{{- if .Values.global -}}
  {{- $fallbackOpts := .Values.global.fallbackOptions -}}
  {{- if $fallbackOpts -}}
    {{- $valueTmp := get $fallbackOpts $nome -}}
    {{- if $valueTmp -}}
      {{- $value = $valueTmp -}}
    {{- end -}}
  {{- end -}}
{{- end -}}

{{- default $value -}}
{{- end -}}

{{/*
aplic.hostnameFallback

Retorna o hostnameFallback, quando existir
*/}}
{{- define "aplic.hostnameFallback" -}}
{{- default (include "aplic.pegaVariavelFallback" (merge (dict "nome" "hostname") .)) -}}
{{- end -}}

{{/*
aplic.ingressClassInterno

Retorna o ingressClassInternoFallback, quando existir
*/}}
{{- define "aplic.ingressClassInternoFallback" -}}
{{- default (include "aplic.pegaVariavelFallback" (merge (dict "nome" "ingressClassInterno") .)) -}}
{{- end -}}

{{/*
aplic.ingressClassExterno

Retorna o ingressClassExternoFallback, quando existir
*/}}
{{- define "aplic.ingressClassExternoFallback" -}}
{{- default (include "aplic.pegaVariavelFallback" (merge (dict "nome" "ingressClassExterno") .)) -}}
{{- end -}}

{{/*
aplic.ingressTls
*/}}
{{- define "aplic.ingressTls" -}}
{{- $tls := .tls -}}
{{- $root := .root -}}

{{- $deveExibirTlsDoUsuario := true -}}

{{- with $root -}}

  {{- if .Values.global -}}
    {{- $fallbackOpts := .Values.global.fallbackOptions -}}
    {{- if $fallbackOpts -}}
      {{ $deveExibirTlsDoUsuario = false }}
- secretName: {{ get (index $tls 0) "secretName" }}
  hosts:
  - {{ (include "aplic.hostnameFallback" $root) }}
    {{- end -}}
  {{- end -}}

  {{- if $deveExibirTlsDoUsuario -}}
  {{- toYaml $tls }}
  {{- end -}}

{{- end -}}
{{- end -}}

{{- define "aplic.ingress-annotations" -}}
{{- $annotations := .annotations -}}
{{- $ingressClassAnnotationName := .ingressClassAnnotationName -}}
{{- $ingressClass := .ingressClass -}}
{{- $_ := set $annotations $ingressClassAnnotationName $ingressClass -}}
{{- toYaml $annotations -}}
{{- end -}}
