// The site's own plugin. It uses three of the hooks a plugin may have:
//
//   pages(ctx)          adds pages to the site: a glossary built from
//                       data/terms.yml, a list of every public page, and a
//                       review page under staff/ that the access rules close
//   content(text, ctx)  turns {{term:Name}} in any page into a link to the
//                       term, with its definition as the link's title
//   theme               a link to the glossary in the top bar (theme.mjs)
//
// It imports js-yaml, which mdbook itself depends on, so it needs no
// node_modules of its own.
import yaml from 'js-yaml'

const anchor = (s) =>
  s.toLowerCase().normalize('NFKD').replace(/[̀-ͯ]/g, '').replace(/[^a-z0-9]+/g, '-').replace(/^-|-$/g, '')

// pages() runs once, before any page's content() hook, so the terms it reads
// are there when the pages that cite them are rewritten.
let terms = []

export default {
  name: 'glossary',

  pages(ctx) {
    const file = ctx.options.file || 'data/terms.yml'
    terms = (yaml.load(ctx.readFile(file)) || []).sort((a, b) => a.term.localeCompare(b.term))

    const glossary = ['# Glossary', '', `Built from \`${file}\` when the site is built.`, '']
    for (const t of terms) glossary.push(`## ${t.term}`, '', t.text, '')

    // ctx.pages is every page of the site with who may read it. This list is
    // public, so it leaves out the pages a reader may not be allowed to open:
    // their titles would otherwise reach everyone.
    const open = ctx.pages.filter((p) => p.access === 'public')
    const index = ['# Every page', '', 'Every page anyone may read, listed by the `glossary` plugin.', '']
    for (const p of open) index.push(`- [${p.names[0] || p.dest}](${p.link})`)

    const unused = terms.filter((t) => !t.seeAlso)
    const review = [
      '# Terms to review',
      '',
      'A page the plugin adds under `staff/`, so the access rules make it teachers-only, like',
      'any page written there.',
      '',
      ...unused.map((t) => `- **${t.term}** has no *see also*`)
    ]

    return [
      { path: 'glossary.md', content: glossary.join('\n'), sidebar: true },
      { path: 'all-pages.md', content: index.join('\n'), title: 'Every page', sidebar: true },
      { path: 'staff/terms-to-review.md', content: review.join('\n'), sidebar: true }
    ]
  },

  content(text, ctx) {
    // Code is left as written: a fence or `inline code` may show the syntax itself.
    return text.replace(/(```[\s\S]*?```|`[^`\n]*`)|\{\{term:([^}]+)\}\}/g, (whole, code, name) => {
      if (code) return code
      const t = terms.find((x) => x.term.toLowerCase() === name.trim().toLowerCase())
      if (!t) {
        ctx.warn(`no term "${name.trim()}" in the glossary`)
        return name.trim()
      }
      return `[${name.trim()}](/glossary#${anchor(t.term)} "${t.text.replace(/"/g, "'")}")`
    })
  },

  theme: './theme.mjs',
  // Only this part of the options reaches the browser.
  clientOptions: (options) => ({ label: options.label || 'Glossary' })
}
