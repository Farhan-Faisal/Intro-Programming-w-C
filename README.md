# 💻 Introduction to Programming with C

Notes, worked examples and exercises for learning to program in C, from your first `printf` to operators, decisions, loops, arrays, strings, memory and pointers, and functions. The material largely follows what I taught in [CSC 2113 Programming Language 1](https://www.aiub.edu/faculties/engg/departments/eee/program/undergraduate-program/course-description) at [American International University-Bangladesh (AIUB)](https://www.aiub.edu) in Fall 2026.

## 🛠️ Built with

This site was my attempt at learning Zola and hosting something on my own domain.

- [Zola](https://www.getzola.org), a static site generator. Every topic is a Markdown file in `content/`.
- [highlight.js](https://highlightjs.org) for code highlighting.
- [Vercel](https://vercel.com) for hosting.

## 📁 Repo structure

```
.
├── config.toml          site title, author and course line
├── content/
│   ├── _index.md        topic 1, which is also the home page
│   └── <topic>.md       topics 2 to 11, one file each
├── templates/
│   ├── base.html        header, theme toggle and footer
│   ├── index.html       home page
│   ├── topic.html       every other topic
│   ├── partials/        layout shared by the home page and topics
│   └── 404.html
├── static/
│   ├── css/site.css     all styling, dark and light
│   ├── images/pl1-c/    figures used in the notes
│   ├── js/              highlight.js
│   └── favicon.*        site icon
├── build.sh             downloads Zola and builds the site on Vercel
├── vercel.json          Vercel settings
└── LICENSE
```

## 📜 License

The notes and the site are licensed under [Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0)](LICENSE). You are free to share and adapt them, as long as you credit Farhan Faisal and release your changes under the same license.
