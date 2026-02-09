# 🛠️ Automação de Ambiente: Programas Essenciais (Zorin OS / Ubuntu)

Este repositório contém um script de automação (`install.sh`) projetado para configurar rapidamente o seu ambiente de software no Linux. O foco é garantir a instalação de ferramentas essenciais com paridade de versões em relação a ambientes de desenvolvimento modernos.

O script automatiza a adição de repositórios (PPAs), chaves GPG e a instalação de pacotes que muitas vezes não estão disponíveis em suas versões mais recentes nos repositórios padrão do sistema.

---

## 📋 Softwares & Estratégia de Instalação

Abaixo estão os softwares incluídos e o método utilizado para garantir estabilidade e atualizações:

| Software | Versão | Método | Justificativa |
| :--- | :--- | :--- | :--- |
| **Google Chrome** | Estável | `.deb` Oficial | Versão nativa para melhor integração com o sistema. |
| **Node.js** | v22 (LTS) | NodeSource | Garante a versão LTS mais recente (o `apt` padrão costuma ser defasado). |
| **qBittorrent** | v5.x | PPA Oficial | Acesso às funcionalidades da versão 5.x estável. |
| **Postman** | Última | Snap | Facilidade de atualização e isolamento de dependências. |
| **Termius** | Última | Snap | Sincronização segura de chaves SSH e updates automáticos. |
| **VLC** | v3.0+ | Apt (Repo) | Versão estável com amplo suporte a codecs. |

---

## 🚀 Como Utilizar

Siga os passos abaixo para executar a instalação:

### 1. Preparação
Abra o terminal na pasta onde você clonou o repositório:

```bash
cd programas-instalados
```

### 2. Permissão de Execução
Garanta que o script tenha permissão para ser executado:

```bash
chmod +x install.sh
```

### 3. Execução
Inicie o processo de instalação. Você precisará digitar sua senha de `sudo` quando solicitado.

```bash
./install.sh
```

---

## ✅ Pós-Instalação

Após a conclusão do script, siga estas recomendações:

1. **Reinicie o terminal:** Feche e abra o terminal novamente para que o `node` e outros binários sejam reconhecidos corretamente no seu PATH.
2. **Verifique as versões:**
   ```bash
   node -v       # Deve retornar v22.x
   qbittorrent --version # Deve retornar v5.x
   ```

---

## ⚠️ Notas de Manutenção

* **Conflitos:** Se você já possuir o Google Chrome instalado via Flatpak (Loja de Software), recomenda-se removê-lo para evitar duplicidade.
* **Atualizações:**
  * Apps via `apt` (Chrome, Node, VLC, qBittorrent) são atualizados normalmente com `sudo apt update && sudo apt upgrade`.
  * Apps via `snap` (Postman, Termius) são atualizados automaticamente pelo daemon do Snap.

---

## 🤝 Contribuição

Sinta-se à vontade para adaptar este script para incluir outros softwares de sua preferência!
