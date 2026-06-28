# 🖼️ Kindle Custom Screensavers (KUAL Extension)

Uma solução leve e segura para usar capas de descanso de tela personalizadas em Kindles mais recentes (testado no Kindle 11ª Geração 2022 - Firmware 5.18.3).

## ⚠️ O Problema

Em versões de firmware mais recentes (como a 5.18.x), o clássico pacote `linkss` parou de funcionar corretamente. O sistema ignora os atalhos simbólicos (_symlinks_) criados nas pastas originais e passou a gerenciar os _screensavers_ através de um serviço dinâmico chamado `com.lab126.blanket`.

Esta extensão do **KUAL** resolve isso ao criar um _bind mount_ temporário na memória RAM e forçar o serviço do Kindle a recarregar o módulo de descanso de tela, sem alterar os arquivos de fábrica e sem risco de _bootloops_.

---

## 📋 Pré-requisitos

- Um Kindle com **Jailbreak** ativo.
- **KUAL** (Kindle Unified Application Launcher) instalado.
- Suas imagens customizadas com a resolução exata do seu Kindle (Ex: `1080 x 1440` para o Basic 11ª Gen).

---

## 🚀 Instalação da Extensão

1. Faça o download deste repositório.
2. Conecte o seu Kindle ao computador via cabo USB.
3. Copie a pasta `custom_screensavers` inteira para dentro do diretório `/extensions/` na raiz do seu Kindle.
   - O caminho final deve ficar: `Kindle/extensions/custom_screensavers/`

---

## 🖼️ Como preparar suas imagens

O firmware moderno do Kindle é rigoroso: ele exige **exatamente 20 imagens** com nomes específicos para que o ciclo de descanso de tela não falhe e cause uma "tela branca".

1. Crie (se não existir) a seguinte pasta no seu Kindle:
   `Kindle/linkss/screensavers/`
2. Coloque as suas imagens dentro desta pasta.
3. **MUITO IMPORTANTE:** Você precisa ter exatamente **20 arquivos** (em formato `.png`), e eles devem obrigatoriamente ser renomeados desta forma:
   - `bg_ss00.png`
   - `bg_ss01.png`
   - `bg_ss02.png`
   - ... e assim por diante, até `bg_ss19.png`.

> **Dica:** Se você tiver menos de 20 imagens diferentes, basta duplicar algumas e renomeá-las para preencher os 20 espaços obrigatórios.

---

## 🎮 Como Usar

1. Desconecte o Kindle do computador com segurança.
2. Abra o **KUAL** no seu Kindle.
3. Navegue até o menu **Capas Customizadas**.
4. Clique em **Ativar Capas**.
5. Pressione o botão físico de bloquear a tela e pronto!

### 🔄 Observação sobre reinicialização

Por segurança, esta modificação roda apenas na memória RAM para não quebrar a inicialização do seu Kindle. Isso significa que **toda vez que você reiniciar o Kindle completamente**, ele voltará a exibir as capas originais da Amazon.

Para voltar a usar as suas capas após um reinício, basta abrir o KUAL e clicar em **Ativar Capas** novamente.

---

## 🛠️ Como funciona (Under the hood)

Para fins de pesquisa, a lógica deste script consiste em:

1. Conceder permissão de escrita temporária (`mntroot rw`).
2. Fazer um `mount --bind` da sua pasta `/mnt/us/linkss/screensavers` por cima do diretório oficial do sistema `/usr/share/blanket/screensaver`.
3. Usar o barramento LIPC da Amazon para descarregar e carregar o serviço do sistema sob demanda:
   ```bash
   lipc-set-prop com.lab126.blanket unload screensaver
   lipc-set-prop com.lab126.blanket load screensaver
   ```
