// Browser side: a link to the glossary in the top bar. `vue` and `vitepress`
// resolve because mdbook runs the plugin from a copy beside its own packages.
import { defineComponent, h } from 'vue'
import { withBase } from 'vitepress'

const GlossaryLink = defineComponent({
  name: 'SiteGlossaryLink',
  props: { options: { type: Object, default: () => ({}) } },
  setup(props) {
    return () => h('a', { class: 'site-glossary-link', href: withBase('/glossary'), style: 'margin-left:12px;font-size:14px' }, props.options.label)
  }
})

export default { slots: { 'nav-bar-content-after': GlossaryLink } }
