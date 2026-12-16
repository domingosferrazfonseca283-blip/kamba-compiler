# Ambiente de compilação do KambaOS

## Decisão técnica

O TECNO Spark 20 (KJ5) é o dispositivo-alvo, não a máquina de compilação recomendada. O Android/Termux do telefone é ARM64 e não deve ser tratado como ambiente suportado para compilar AOSP completo.

Para uma compilação AOSP, preparar uma máquina Linux x86_64 dedicada. A documentação oficial do Android Open Source Project deve ser a referência final para versão do Ubuntu, pacotes, espaço em disco, RAM, Java e comandos de sincronização: https://source.android.com/docs/setup/start/requirements

## Requisitos de preparação

- Linux x86_64 numa máquina física ou virtual.
- Git e Repo instalados conforme a documentação AOSP.
- Python 3 e ferramentas de compilação exigidas pela branch AOSP escolhida.
- Armazenamento livre amplo; o checkout e os artefactos AOSP ocupam centenas de GB.
- RAM suficiente para a branch e número de tarefas escolhidos.
- Ligação estável à Internet.
- Espaço separado para cópias de segurança e artefactos de compilação.

Não fixar uma versão AOSP nem instalar dependências às cegas antes de escolher uma branch compatível e confirmar os requisitos oficiais dessa branch.

## Estado específico do KJ5

Ainda não estão confirmados neste repositório:
- código-fonte do kernel correspondente ao KJ5;
- configuração do kernel e device tree;
- DTBO e módulos vendor correspondentes;
- pacote de firmware stock completo e respetivos hashes;
- árvore de dispositivo Android;
- compatibilidade de uma branch AOSP específica;
- método oficial/autorizado de desbloqueio do bootloader.

O SoC reportado como MT6768, a ABI arm64 e o suporte Treble não bastam para provar que uma imagem genérica arranca neste telefone.

## Fluxo de trabalho

1. Recolher propriedades do dispositivo sem alterar partições.
2. Obter firmware stock exato para KJ5-OP e validar origem e SHA-256.
3. Localizar fontes OEM do kernel e identificar a revisão/configuração exatas.
4. Inventariar partições, fstab, boot image, vendor_boot (se existir), dtbo e módulos, usando documentação e ficheiros oficiais.
5. Identificar uma base AOSP e confirmar compatibilidade com a versão Android/vendor do firmware.
6. Criar a árvore de dispositivo apenas com dados comprovados.
7. Compilar e validar primeiro em ambiente de desenvolvimento; não instalar no telefone até existir recuperação stock testada e procedimento de recuperação documentado.

## Regra de segurança

Não desbloquear, formatar, apagar, escrever ou fazer flash de partições com imagens genéricas ou não verificadas. Manter o firmware stock exato e um plano de recuperação antes de qualquer teste no dispositivo.
