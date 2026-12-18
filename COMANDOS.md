# Comandos Essenciais — NixOS (`~/nixos-config`)

Guia rápido de consulta para o dia a dia nesta configuração.

## Estrutura da pasta

| Arquivo | O que faz |
| --- | --- |
| `flake.nix` | Entradas externas (`nixpkgs`, `helium`, `sonora`, `nixos-conf-editor`, `elegant-grub2-themes`) e módulos ativos |
| `flake.lock` | Versões exatas travadas das entradas do flake |
| `configuration.nix` | Base do sistema (boot/GRUB, tema do GRUB, usuário, KDE, `nh`, `zramSwap`, `EDITOR`) |
| `hardware-configuration.nix` | Gerado por máquina (cada PC tem o seu — não copie o da VM para outro PC) |
| `packages.nix` | Lista de pacotes instalados no sistema |
| `bash.nix` | Completion, prompt Starship, utilitários de terminal e aliases do NixOS (`nclean`, `ngc`) |
| `edid-180hz.nix` / `.bin` | EDID customizado de 180 Hz da VM |

---

## Aplicar mudanças e gerações

```bash
nh os switch          # Builda e ativa a nova configuração agora
nh os test            # Ativa só nesta sessão (não altera o boot)
nh os boot            # Prepara para o próximo boot (não ativa agora)
nh os switch --update # Atualiza o flake.lock e já aplica
```

Listar e reverter gerações:

```bash
sudo nix-env --list-generations --profile /nix/var/nix/profiles/system
sudo nixos-rebuild switch --rollback   # Volta para a geração anterior
```
*(Em caso de problema no boot, escolha a geração anterior direto no menu do GRUB.)*

---

## Buscar e testar pacotes

```bash
ns                     # TUI interativa (nix-search-tv + fzf)
nh search nome         # Busca pacotes pelo terminal
nh search options nome # Busca opções do NixOS
```

* Dica no `ns`: digite `nixpkgs/ nome` para filtrar só pacotes instaláveis direto em `packages.nix`.
* **Testar sem instalar:**
  ```bash
  nix shell nixpkgs#btop -c btop
  nix run nixpkgs#btop
  ```
* **Instalar de vez:** adicione o nome em `~/nixos-config/packages.nix` e rode `nh os switch`.

---

## Limpeza de disco

Aliases declarados em `bash.nix`:

```bash
nclean  # Limpeza segura: nh clean all --keep 3 --keep-since 4d
ngc     # Limpeza total: sudo nix-collect-garbage -d && sudo fstrim -av
```

Outros comandos úteis:

```bash
df -h /                     # Conferir espaço livre
sudo nix-store --optimise   # Desduplicar arquivos idênticos no /nix/store
```

---

## Formatação e Neovim

```bash
nixfmt ~/nixos-config/*.nix   # Formatar todos os arquivos .nix
```
*(Ao salvar um `.nix` no Neovim, o `nixfmt` roda sozinho.)*

Atalhos do Neovim (`Espaço` = leader):

| Atalho | Ação |
| --- | --- |
| `Espaço + e` | Abrir/fechar árvore de arquivos (`neo-tree`) |
| `Espaço + ff` | Buscar arquivo (`telescope`) |
| `Espaço + fg` | Buscar texto nos arquivos |
| `Espaço + fm` | Formatar arquivo agora |
| `K` / `gd` | Documentação / ir para definição (LSP) |
| `Espaço + rn` | Renomear símbolo |
| `Espaço + d` | Ver erro na linha (`[d` / `]d` navega entre erros) |

---

## Flakes e Git

> **Regra de ouro:** em um repositório Git, o Nix Flakes **só enxerga arquivos adicionados ao Git**. Sempre que criar um arquivo `.nix` novo, rode `git add arquivo.nix` antes do `nh os switch`.

```bash
cd ~/nixos-config
git status
git add .
git commit -m "descreva a mudança"
git push
```

Atualizar dependências do flake:

```bash
nix flake update             # Atualiza todas as entradas do flake.lock
nix flake update nixpkgs     # Atualiza só o nixpkgs
```

---

## Checklist antes de subir para o GitHub

1. **Revisar arquivos específicos da VM:**
   * `edid-180hz.nix` e `edid-180hz.bin` (só faz sentido na VM).
   * Ao instalar em outro PC, substitua o `hardware-configuration.nix` pelo gerado na nova máquina.
2. **Configurar Git (se ainda não configurou):**
   ```bash
   git config --global user.name "Seu Nome"
   git config --global user.email "seu@email.com"
   ```

---

## Lembretes para quando instalar no PC real

**Placa-mãe com chip Super I/O IT8655 (`configuration.nix`):**
```nix
boot.extraModulePackages = [ config.boot.kernelPackages.it87 ];
boot.kernelModules = [ "it87" ];
```

**Swapfile de 8 GiB + ZRAM 100% (`configuration.nix`):**
```nix
swapDevices = [
  {
    device = "/var/lib/swapfile";
    size = 8 * 1024;
    priority = 10; # menor que o zram (100), entra só como fallback
  }
];
```

---

## Diagnóstico rápido

```bash
uname -r        # Kernel ativo
swapon --show   # Swaps ativos e prioridades
free -h         # Uso de RAM e swap
lsblk -f        # Discos e partições
```
