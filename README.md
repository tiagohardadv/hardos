# HardOS Lite 0.1 — base de desenvolvimento

**HardOS** é um projeto de distribuição Linux baseada no Debian 13 (Trixie). Esta primeira etapa prepara a edição **HardOS Lite**, com XFCE, para computadores x86-64.

> **Estado:** estrutura inicial de compilação publicada. A ISO ainda precisa ser compilada e testada em máquina virtual e hardware real; não é uma versão pronta para uso diário.

## Decisões desta versão

- Base: Debian 13 (Trixie).
- Arquitetura inicial: `amd64` (PCs e notebooks x86-64).
- Ambiente gráfico: XFCE.
- Instalador: Calamares, usando os módulos e configurações Debian como ponto de partida e identidade HardOS na tela do instalador.
- Idioma e teclado padrão da sessão live: português do Brasil / ABNT2 (`pt_BR.UTF-8`, `br`). O instalador permitirá alterar essas opções.
- Repositórios: `main` e `non-free-firmware`. O repositório `non-free` não é habilitado por padrão.
- Loja: GNOME Software com suporte Flatpak, além do gerenciador de pacotes Debian.
- Licença do código próprio: GPL-3.0-or-later. Pacotes de terceiros conservam suas próprias licenças.

## Estrutura do projeto

O código-fonte completo está no arquivo `hardos-lite-0.1.tar.gz`. Extraia-o na raiz do repositório para visualizar a árvore de trabalho:

```bash
tar -xzf hardos-lite-0.1.tar.gz
```

A estrutura extraída contém `auto/`, `config/`, `scripts/`, `docs/` e o fluxo do GitHub Actions.

## Compilação na nuvem (GitHub Actions)

O repositório público está configurado para iniciar a compilação automaticamente após alterações na branch `main`. Também é possível iniciar uma compilação manual:

1. Abra a aba **Actions** do repositório.
2. Selecione **Build HardOS Lite ISO**.
3. Clique em **Run workflow** e confirme a branch `main`.
4. Ao terminar, abra a execução e baixe o artefato `HardOS-Lite-0.1-ISO`.

A compilação ocorre dentro de um contêiner Debian 13 (Trixie), em um executor Linux temporário do GitHub. Não é necessário instalar Debian ou Linux no computador Windows do desenvolvedor.

O executor Linux padrão tem 14 GB de SSD. O fluxo tenta liberar espaço removendo ferramentas pré-instaladas que não são usadas pelo processo e verifica se há pelo menos 7 GiB livres antes de começar. Essa margem é um limite mínimo operacional, não uma garantia de que o espaço será suficiente: se a compilação crescer ou o executor disponibilizar menos espaço, será necessário usar um executor com armazenamento maior ou reduzir a imagem. Os logs da compilação são disponibilizados como artefato quando ocorre uma falha.

O artefato da ISO fica disponível por sete dias. Baixe-o e guarde uma cópia local depois de cada compilação aprovada. A conclusão do workflow significa que a imagem foi gerada; não significa que o sistema esteja validado em hardware.

## Compilar localmente

A compilação local é opcional. Se for usada, prefira Debian 13 amd64 atualizado, com conexão à internet e pelo menos 25 GB livres:

```bash
sudo apt update
sudo apt install live-build debootstrap xorriso squashfs-tools
cd hardos
./scripts/preflight.sh
sudo ./scripts/build-iso.sh
```

Para limpar os arquivos intermediários:

```bash
sudo ./scripts/clean.sh
```

## Teste antes de instalar

Inicialize a ISO primeiro em uma máquina virtual (por exemplo, VirtualBox ou QEMU). Verifique boot UEFI e BIOS quando disponível, sessão live, rede, áudio, suspensão, instalação em disco virtual, reinicialização e boot do sistema instalado.

**Não instale em um computador com dados importantes antes de validar a ISO em máquina virtual e confirmar o funcionamento do instalador.**

## Próximas entregas

1. Executar a primeira compilação automatizada e corrigir os erros apresentados.
2. Testar o Calamares e a instalação em UEFI/BIOS.
3. Validar o painel XFCE e a identidade visual numa sessão live real.
4. Criar o Painel de Controle HardOS e aprimorar a experiência de boas-vindas.
5. Validar drivers, firmware, codecs e a loja Flatpak em hardware real.
6. Só então iniciar a edição Standard e o perfil gamer completo.

## Aviso sobre a base

O HardOS é um sistema derivado do Debian. Ele não é produzido, aprovado ou mantido pelo Projeto Debian. Marcas e componentes de terceiros permanecem sujeitos aos seus respectivos titulares e licenças.