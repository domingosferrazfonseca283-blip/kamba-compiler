# Fluxo de trabalho no Termux

O Termux serve para gerir o repositório, recolher propriedades Android em modo de leitura e editar documentação. Não é o ambiente recomendado para compilar AOSP completo.

## 1. Instalar ferramentas

```bash
pkg update
pkg install git bash coreutils
```

## 2. Obter ou atualizar o projeto

Primeira utilização:

```bash
cd ~
git clone https://github.com/domingosferrazfonseca283-blip/kamba-compiler.git
cd kamba-compiler
```

Atualizações seguintes:

```bash
cd ~/kamba-compiler
git pull --ff-only
```

## 3. Recolher informação do telefone

```bash
cd ~/kamba-compiler
bash scripts/collect-device-info.sh
```

Para guardar um relatório local com permissões privadas:

```bash
bash scripts/collect-device-info-to-file.sh
```

O relatório é guardado em `reports/local/`, pasta ignorada pelo Git. Revê o conteúdo antes de partilhar: propriedades do sistema podem revelar identificadores, versões e detalhes do dispositivo.

## 4. Consultar o estado do projeto

```bash
cat README.md
cat docs/device-support.md
cat docs/roadmap.md
cat docs/build-host.md
```

## 5. Atualizar o repositório

```bash
git status --short
git pull --ff-only
```

Não publiques relatórios locais, números de série, IMEI, endereços, tokens, dados pessoais ou ficheiros proprietários.

## Limite importante

Nenhum destes comandos desbloqueia o bootloader ou instala KambaOS. Não executar comandos de flash, erase, format ou unlock como parte deste fluxo. A instalação só poderá ser considerada depois de existir suporte específico e verificado para KJ5-OP, firmware correspondente e recuperação stock comprovada.
