---
theme: seriph
title: Your Presentation Title
author: Your Name
keywords: Slidev, Presentation, AI
colorSchema: dark
class: text-center
drawings:
  persist: false
transition: slide-left
mdc: true
fonts:
  sans: Roboto
  serif: Roboto Slab
  mono: Fira Code
---

# Welcome to Slidev

AI-Powered Presentation Template

<div class="pt-12">
  <span @click="$slidev.nav.next" class="px-2 py-1 rounded cursor-pointer" hover="bg-white bg-opacity-10">
    Press Space for next page <carbon:arrow-right class="inline"/>
  </span>
</div>

<div class="abs-br m-6 flex gap-2">
  <button @click="$slidev.nav.openInEditor()" title="Open in Editor" class="text-xl icon-btn opacity-50 !border-none !hover:text-white">
    <carbon:edit />
  </button>
  <a href="https://github.com/slidevjs/slidev" target="_blank" alt="GitHub" title="Open in GitHub" class="text-xl icon-btn opacity-50 !border-none !hover:text-white">
    <carbon:logo-github />
  </a>
</div>

<!--
Welcome slide with navigation hints
-->

---

# What is Slidev?

Slidev is a presentation slides generator and framework powered by Vue.js.

<br>

- 🎨 **Theming** - Built-in themes and can be customized
- 🎯 **Developer Friendly** - Use your favorite editor and workflow
- 🚀 **Fast** - Built on Vite for instant HMR
- 🎪 **Interactive** - Embed Vue components to enhance your expressions
- 🎨 **Writable** - Markdown on the left, Preview on the right
- 📱 **Presenter Mode** - Use [another window](https://sli.dev/guide/presenter-mode.html) to control your slides

<br>
<br>

Read more about [**Why Slidev?**](https://sli.dev/guide/why)

<!--
Slidev makes creating presentations fun and developer-friendly
-->

---

# Navigation

Hover on the bottom-left corner to see the navigation's controls panel, [learn more](https://sli.dev/guide/navigation.html)

### Keyboard Shortcuts

|     |     |
| --- | --- |
| <kbd>right</kbd> / <kbd>space</kbd> | next animation or slide |
| <kbd>left</kbd> | previous animation or slide |
| <kbd>up</kbd> | previous slide |
| <kbd>down</kbd> | next slide |

<!--
Navigation controls and keyboard shortcuts
-->

---

# AI-Powered Features

This template includes integration with **slidev-mcp** for AI-powered slide creation.

<br>

### Available AI Features:

- 🤖 Create slides using natural language
- 📝 Generate content automatically
- 🎨 Customize themes and layouts
- ✨ Enhance presentations with AI assistance

<br>

See `SETUP.md` for configuration instructions.

<!--
AI features available through slidev-mcp integration
-->

---

# Layouts

<br>
<br>

<div class="grid grid-cols-2 gap-x-4 gap-y-2 -ml-2">
  <div>

### Default

Centered content

</div>
  <div>

### Two Columns

Content splits into two columns

</div>
  <div>

### Image Right

Text on left, image on right

</div>
  <div>

### Cover

Perfect for title slides

</div>
</div>

<br>
<br>

More layouts available - see [layouts documentation](https://sli.dev/builtin/layouts.html)

<!--
Different layout options available in Slidev
-->

---

# Code Blocks

Use code snippets and get the highlighting directly!

```ts {all|2|1-6}
// filename: example.ts
interface User {
  id: number
  firstName: string
  lastName: string
  role: string
}

function createUser(firstName: string, lastName: string, role: string): User {
  return {
    id: Math.random(),
    firstName,
    lastName,
    role,
  }
}
```

<arrow v-click="3" x1="220" y1="380" x2="220" y2="330" color="#564" width="3" arrowSize="1" />

[Learn more](https://sli.dev/guide/syntax.html#line-highlighting)

<!--
Code highlighting with line numbers and animations
-->

---

# Components

<div class="grid grid-cols-3 gap-4 pt-4 -mb-6">

<div>

### Trees
- Node.js
  - Express
  - Fastify
  - NestJS
- Python
  - FastAPI
  - Django
  - Flask

</div>

<div>

### Tasks

- [x] Plan the presentation
- [ ] Create slides
- [ ] Practice delivery
- [ ] Get feedback

</div>

<div>

### Grid

<div class="grid grid-cols-2 gap-2">
  <div class="border border-blue-400 border-opacity-20 rounded p-2 text-center">1</div>
  <div class="border border-blue-400 border-opacity-20 rounded p-2 text-center">2</div>
  <div class="border border-blue-400 border-opacity-20 rounded p-2 text-center">3</div>
  <div class="border border-blue-400 border-opacity-20 rounded p-2 text-center">4</div>
</div>

</div>

</div>

<br>
<br>

More components available - see [components documentation](https://sli.dev/builtin/components.html)

<!--
Various component examples
-->

---

# Animations

Animations can be controlled with clicks

<div v-click class="mt-4">
  <p>This appears on click 1</p>
</div>

<div v-click="2" class="mt-4">
  <p>This appears on click 2</p>
</div>

<div v-click="3" class="mt-4">
  <p>This appears on click 3</p>
</div>

<v-clicks>

- First item
- Second item
- Third item
- Fourth item

</v-clicks>

<!--
Animation examples with v-click directive
-->

---

# Diagrams

Create diagrams with Mermaid

```mermaid
flowchart LR
    A[Start] --> B{Decision}
    B -->|Yes| C[Action 1]
    B -->|No| D[Action 2]
    C --> E[End]
    D --> E
```

<!--
Mermaid diagram example
-->

---

# Math

Inline math: $E = mc^2$

Block math:

$$
\sum_{i=1}^{n} i = \frac{n(n+1)}{2}
$$

<!--
LaTeX math examples
-->

---

# Images

<div class="flex justify-center">
  <img src="https://source.unsplash.com/800x600/?nature" alt="Example" class="rounded-lg shadow-lg" />
</div>

<!--
Image example - replace with your own images
-->

---

# Quotes

<Quote author="Slidev Team">
  Slidev makes creating presentations fun and developer-friendly!
</Quote>

<!--
Quote component example
-->

---

# Two Columns Layout

<div class="grid grid-cols-2 gap-4">

<div>

## Left Column

Content goes here

- Item 1
- Item 2
- Item 3

</div>

<div>

## Right Column

More content here

- Point A
- Point B
- Point C

</div>

</div>

<!--
Two column layout example
-->

---

# Lists

## Unordered List

- First item
- Second item
  - Nested item
  - Another nested item
- Third item

## Ordered List

1. First step
2. Second step
3. Third step

## Task List

- [x] Completed task
- [ ] Pending task
- [ ] Another task

<!--
Different list types
-->

---

# Tables

| Feature | Slidev | PowerPoint |
|---------|--------|------------|
| Markdown | ✅ | ❌ |
| Code Highlighting | ✅ | ❌ |
| Developer Friendly | ✅ | ❌ |
| Version Control | ✅ | ❌ |
| Custom Components | ✅ | ❌ |

<!--
Table example comparing features
-->

---

# Steps

<Steps>

<Step title="Step 1">
  Install dependencies

  ```bash
  pnpm install
  ```
</Step>

<Step title="Step 2">
  Start dev server

  ```bash
  pnpm dev
  ```
</Step>

<Step title="Step 3">
  Edit slides.md and see changes live!
</Step>

</Steps>

<!--
Steps component example
-->

---

# Code Highlighting

Different languages supported:

```javascript
// JavaScript
function greet(name) {
  return `Hello, ${name}!`;
}
```

```python
# Python
def greet(name):
    return f"Hello, {name}!"
```

```rust
// Rust
fn greet(name: &str) -> String {
    format!("Hello, {}!", name)
}
```

<!--
Code highlighting examples
-->

---

# Notes

Press `N` to toggle presenter mode and see these notes!

<!--
These are presenter notes. They won't appear in the presentation,
but you can see them in presenter mode.
-->

---

# Learn More

[Documentations](https://sli.dev) · [GitHub](https://github.com/slidevjs/slidev) · [Showcases](https://sli.dev/showcases.html)

---

# Questions?

Get started by editing `slides.md`

<div class="mt-8 text-center">
  <p class="text-sm opacity-50">Happy presenting! 🎉</p>
</div>

<!--
End of presentation
-->
