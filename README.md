# KM Moda Fitness - Sistema de Controle de Estoque e Vendas

Uma aplicação web dinâmica e responsiva para gerenciamento centralizado de estoque e vendas de um e-commerce de moda fitness. O sistema oferece uma interface intuitiva para monitorar vendas em tempo real, gerenciar inventário de produtos e acompanhar pedidos.

## 📋 Visão Geral

O **KM Moda Fitness** é um sistema web desenvolvido como parte de um projeto acadêmico de análise de requisitos e desenvolvimento web. A aplicação resolve o problema de fragmentação de dados em e-commerces pequenos e médios, centralizando informações de produtos, estoque e vendas em uma única plataforma.

### Problemas Resolvidos

- **Gestão manual de estoque:** Elimina processos manuais e suscetíveis a erros
- **Falta de visibilidade:** Oferece dashboards em tempo real com KPIs e alertas
- **Dificuldade na precificação:** Dados consolidados facilitam decisões estratégicas
- **Controle de variações:** Suporta múltiplas variações de produtos (tamanho, cor)

## 🎨 Decisões de Design

### Arquitetura Técnica

| Componente | Tecnologia | Justificativa |
|-----------|-----------|--------------|
| Framework Frontend | React 19 | Componentes reutilizáveis, renderização eficiente, grande comunidade |
| Estilização | Tailwind CSS 4 | Utility-first, responsivo por padrão, customizável com CSS variables |
| Roteamento | Wouter | Leve, simples, adequado para aplicações estáticas |
| UI Components | shadcn/ui | Componentes acessíveis, bem documentados, fáceis de customizar |
| Visualização de Dados | Recharts | Gráficos responsivos, suporta múltiplos tipos (linha, barra, pizza) |
| Build Tool | Vite | Inicialização rápida, HMR instantâneo, otimização de produção |

### Filosofia de Design

A aplicação segue uma **filosofia de design energética e moderna**, apropriada para a marca fitness:

- **Cor primária:** Neon verde (#84cc16) como acento para ações importantes e indicadores positivos
- **Tipografia:** Hierarquia clara com pesos variados para guiar a leitura
- **Espaçamento:** Uso generoso de whitespace para clareza e respiração visual
- **Componentes:** Design limpo com bordas suaves e sombras sutis

### Estrutura de Componentes

```
client/src/
├── components/
│   ├── Header.tsx          # Navegação superior com logo e busca
│   ├── Sidebar.tsx         # Menu lateral com navegação
│   ├── KPICard.tsx         # Cartão de indicadores chave
│   └── ui/                 # Componentes shadcn/ui
├── pages/
│   ├── Dashboard.tsx       # Página principal com KPIs e gráficos
│   ├── Inventory.tsx       # Página de gestão de inventário
│   └── NotFound.tsx        # Página 404
├── lib/
│   ├── mockData.ts         # Dados mockados para demonstração
│   └── utils.ts            # Funções utilitárias
├── contexts/
│   └── ThemeContext.tsx    # Contexto de tema (claro/escuro)
└── App.tsx                 # Componente raiz com roteamento
```

## 🚀 Funcionalidades Implementadas

### Dashboard (Página Inicial)

O dashboard oferece uma visão geral completa do negócio com:

- **KPI Cards:** Quatro cartões destacando métricas principais (Vendas Totais, Itens com Baixo Estoque, Pedidos Pendentes, Total de Clientes)
- **Gráfico de Vendas:** Linha temporal mostrando tendência de receita nos últimos 7 dias
- **Distribuição por Categoria:** Gráfico de pizza com proporção de vendas por categoria de produtos
- **Pedidos Recentes:** Lista dos últimos 5 pedidos com status e valor
- **Alertas de Baixo Estoque:** Destaque para produtos com estoque crítico ou baixo

### Gestão de Inventário

A página de inventário permite:

- **Visualização de Produtos:** Tabela completa com todas as informações dos produtos
- **Busca e Filtragem:** Campo de busca por nome/SKU e filtros por status de estoque
- **Indicadores de Status:** Cores visuais (verde, amarelo, vermelho) para rápida identificação
- **Ações Rápidas:** Menu de contexto para editar, ajustar estoque ou deletar produtos
- **Resumo de Estoque:** Cards com contagem de produtos por status

### Navegação

- **Header Responsivo:** Logo, busca e menu de usuário com notificações
- **Sidebar Persistente:** Menu de navegação em desktop, colapsível em mobile
- **Links Ativos:** Indicador visual da página atual

## 📱 Responsividade

A aplicação foi desenvolvida com **mobile-first approach**, garantindo experiência ideal em todos os dispositivos:

| Breakpoint | Comportamento |
|-----------|--------------|
| Mobile (< 640px) | Sidebar colapsível, layout em coluna única, tabela com scroll horizontal |
| Tablet (640px - 1024px) | Sidebar visível, grid de 2 colunas |
| Desktop (> 1024px) | Layout completo com sidebar fixo, grid de 3-4 colunas |

## 🎯 Tecnologias e Boas Práticas

### Acessibilidade

- Semântica HTML5 apropriada (header, nav, main, section)
- Contraste de cores conforme WCAG AA
- Navegação por teclado suportada
- ARIA labels em componentes interativos

### Performance

- Componentes otimizados com React.memo onde necessário
- Lazy loading de gráficos via Recharts
- CSS-in-JS com Tailwind para bundle size reduzido
- Vite com tree-shaking automático

### Manutenibilidade

- Componentes pequenos e focados em uma responsabilidade
- Props bem tipadas com TypeScript
- Dados centralizados em mockData.ts
- Estilos consistentes via design tokens em index.css

## 📊 Dados Mockados

A aplicação utiliza dados mockados para demonstração. Os dados incluem:

- **8 produtos** com variações de tamanho e cor
- **7 dias** de histórico de vendas
- **5 pedidos recentes** com diferentes status
- **KPIs** com tendências mensais

Para integrar com um backend real, substitua os dados em `client/src/lib/mockData.ts` por chamadas a APIs.

## 🛠️ Configuração e Instalação

### Pré-requisitos

- Node.js 18+ e npm/pnpm
- Git para controle de versão

### Instalação Local

```bash
# Clonar o repositório
git clone https://github.com/seu-usuario/km-moda-fitness.git
cd km-moda-fitness

# Instalar dependências
pnpm install

# Iniciar servidor de desenvolvimento
pnpm dev

# Acessar em http://localhost:3000
```

### Build para Produção

```bash
# Compilar para produção
pnpm build

# Visualizar build localmente
pnpm preview
```

## 📝 Estrutura de Arquivos Importante

| Arquivo | Descrição |
|---------|-----------|
| `client/src/index.css` | Design tokens e estilos globais (cores, tipografia, spacing) |
| `client/src/App.tsx` | Configuração de rotas e layout principal |
| `client/src/lib/mockData.ts` | Dados mockados para demonstração |
| `client/src/pages/Dashboard.tsx` | Página principal com KPIs e gráficos |
| `client/src/pages/Inventory.tsx` | Página de gestão de inventário |

## 🔄 Fluxo de Desenvolvimento

O desenvolvimento seguiu as seguintes etapas:

1. **Análise de Requisitos:** Identificação de funcionalidades essenciais
2. **Design de Interface:** Criação de mockups e definição de paleta de cores
3. **Estruturação:** Organização de componentes e páginas
4. **Implementação:** Desenvolvimento de componentes e lógica
5. **Testes:** Verificação de responsividade e funcionalidades
6. **Documentação:** Criação de README e comentários no código

## 🚀 Próximas Melhorias

As seguintes funcionalidades podem ser adicionadas em versões futuras:

- **Autenticação:** Sistema de login com diferentes perfis de usuário
- **Backend API:** Integração com servidor Node.js/Express
- **Banco de Dados:** Persistência de dados com PostgreSQL
- **Exportação:** Geração de relatórios em PDF/Excel
- **Notificações:** Alertas em tempo real para eventos importantes
- **Gráficos Avançados:** Previsão de demanda com machine learning
- **Mobile App:** Versão nativa para iOS/Android

## 📄 Licença

Este projeto é fornecido como material educacional para fins acadêmicos.

## 👨‍💻 Autor

Desenvolvido como parte do Programa de Extensão UFMS Digital, Módulo 1: Resolução de Problemas e Análise de Requisitos.

---

**Versão:** 1.0.0  
**Data:** Junho de 2026  
**Status:** Completo (MVP)
