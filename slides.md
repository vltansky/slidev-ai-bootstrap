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
The last comment block of each slide will be treated as slide notes. It will be visible and editable in Presenter Mode along with the slide. [Read more in the docs](https://sli.dev/guide/syntax.html#notes)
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

---

# Code

Use code snippets and get the highlighting directly!

```ts {all|2|1-6}
// filename: foobar.ts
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

<style>
.footnotes-sep {
  @apply mt-20 opacity-10;
}
.footnotes {
  @apply text-sm opacity-75;
}
.footnote-backref {
  display: none;
}
</style>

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

---

# Learn More

[Documentations](https://sli.dev) · [GitHub](https://github.com/slidevjs/slidev) · [Showcases](https://sli.dev/showcases.html)

---

# Questions?

Get started by editing `slides.md`

