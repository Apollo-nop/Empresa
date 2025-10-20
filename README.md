# Portfile para Projeto HTML

Este é um portfile especializado para projetos web HTML/CSS/JavaScript usando o vcpkg.

## Arquivos Incluídos

- `portfile.cmake` - Portfile otimizado para projetos web
- `vcpkg.json` - Metadados com features específicas para web
- `index.html` - Página principal de exemplo
- `css/style.css` - Estilos CSS responsivos
- `js/script.js` - JavaScript interativo
- `README.md` - Este arquivo de documentação

## Estrutura do Projeto

```
projeto-html/
├── index.html          # Página principal
├── css/
│   └── style.css       # Estilos CSS
├── js/
│   └── script.js       # JavaScript
├── images/             # Imagens (criado pelo portfile)
├── assets/             # Outros assets (criado pelo portfile)
├── portfile.cmake      # Portfile para vcpkg
└── vcpkg.json          # Metadados do pacote
```

## Como Usar

1. **Personalize o portfile.cmake:**
   - Substitua `[username]/[html-project-name]` pelo seu repositório GitHub
   - Defina a versão e SHA512 hash apropriados
   - Ajuste os caminhos de arquivos conforme sua estrutura

2. **Configure o vcpkg.json:**
   - Atualize o nome, versão e descrição do projeto
   - Configure as features desejadas (minify, sass, typescript, pwa)

3. **Instale o pacote:**
   ```bash
   vcpkg install html-web-project
   ```

4. **Execute o servidor de desenvolvimento:**
   ```bash
   # Windows
   cd web && start-server.bat
   
   # Linux/Mac
   cd web && ./start-server.sh
   
   # Ou manualmente
   cd web && python server.py
   ```

## Features Disponíveis

- **minify**: Minifica arquivos HTML, CSS e JS para produção
- **sass**: Compila arquivos Sass/SCSS para CSS
- **typescript**: Compila TypeScript para JavaScript
- **pwa**: Gera manifest e service worker para PWA

## Estrutura de Instalação

Após a instalação, os arquivos ficam organizados em:
- `web/` - Diretório principal com todos os arquivos web
- `web/css/` - Arquivos CSS
- `web/js/` - Arquivos JavaScript
- `web/images/` - Imagens
- `web/assets/` - Outros assets (fonts, icons, etc.)

## Servidor de Desenvolvimento

O portfile inclui scripts para servidor de desenvolvimento:
- `server.py` - Servidor Python simples
- `start-server.bat` - Script para Windows
- `start-server.sh` - Script para Unix/Linux

## Recursos do Portfile

- Organização automática de arquivos por tipo
- Criação de estrutura de diretórios web
- Scripts de servidor de desenvolvimento
- Documentação de uso integrada
- Suporte a múltiplos formatos de assets

## Recursos Adicionais

- [Documentação oficial do vcpkg](https://vcpkg.readthedocs.io/)
- [Guia de criação de portfiles](https://github.com/Microsoft/vcpkg/blob/master/docs/maintainers/portfile-functions.md)
- [MDN Web Docs](https://developer.mozilla.org/) - Recursos para desenvolvimento web
