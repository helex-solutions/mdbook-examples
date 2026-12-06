This page gives an overview of the basic Markdown syntax supported by almost all Markdown applications. There are minor variations and discrepancies between Markdown processors.
Owliki Markdown is based on [markdown-it](https://github.com/markdown-it/markdown-it), and mdbook renders it with the same engine and the same extensions. The features beyond it are on the [advanced syntax](page:extended-markdown-syntax) page.
Under each example, **Code** opens the Markdown that made it.


## Headers

# Header 1
## Header 2
### Header 3
#### Header 4
##### Header 5
###### Header 6

+++ Code
```
# Header 1
## Header 2
### Header 3
#### Header 4
##### Header 5
###### Header 6
```
+++

## Styling
| Style         | Output                    |
|---------------|---------------------------|
| Bold          | **This is bold text**     |
| Italic        | *This text is italicized* |
| Strikethrough | ~~This was mistaken text~~ |
| Subscript     | H~2~O                     |
| Superscript   | E = mc^2^                 |

+++ Code
```
| Style         | Output                    |
|---------------|---------------------------|
| Bold          | **This is bold text**     |
| Italic        | *This text is italicized* |
| Strikethrough | ~~This was mistaken text~~ |
| Subscript     | H~2~O                     |
| Superscript   | E = mc^2^                 |
```
+++


## Blockquotes
> This is a default blockquote.

> This is a {.is-success} blockquote. {.is-success}

> This is a {.is-info} blockquote. {.is-info}

> This is a {.is-warning} blockquote. {.is-warning}

> This is a {.is-error} blockquote. {.is-error}

+++ Code
```
> This is a default blockquote.

> This is a {.is-success} blockquote. {.is-success}

> This is a {.is-info} blockquote. {.is-info}

> This is a {.is-warning} blockquote. {.is-warning}

> This is a {.is-error} blockquote. {.is-error}
```
+++


## Content Tabs
## {.tabset}
### First Tab

Any content here will go into the first tab...

### Second Tab

Any content here will go into the second tab...

### Third Tab

Any content here will go into the third tab...
##

Pure CSS tabs. No additional JavaScript is run.

+++ Code
```
## Content Tabs
## {.tabset}
### First Tab

Any content here will go into the first tab...

### Second Tab

Any content here will go into the second tab...

### Third Tab

Any content here will go into the third tab...
##
```
+++



## Emojis
:apple:

Can be also be used :fire: inline
+++ Code
```
:apple:

Can be also be used :fire: inline
```
+++

*See the [Emoji Cheat Sheet](https://www.webfx.com/tools/emoji-cheat-sheet/) for the full list of possible options.*


## Horizontal Line
Lorem ipsum dolor

---

Consectetur adipiscing elit

+++ Code
```
Lorem ipsum dolor

---

Consectetur adipiscing elit
```
+++


## Images
![External image](https://www.wikipedia.org/portal/wikipedia.org/assets/img/Wikipedia-logo-v2.png){width=250 title=Wikipedia align=right}
![Internal page attachment](files/64/background.svg){width=300 title="An attachment of this page"}

+++ Code
```
![External image](https://www.wikipedia.org/portal/wikipedia.org/assets/img/Wikipedia-logo-v2.png){width=250 title=Wikipedia align=right}
![Internal page attachment](files/64/background.svg){width=300 title="An attachment of this page"}
```
+++
`files/64/background.svg` is a file in this page's attachments folder, `source/attachments/64/` in the export. Check the [`<img>`](https://developer.mozilla.org/en-US/docs/Web/HTML/Element/img) specification for additional parameters.


## HTML
:bookmark_tabs: HTML tags are **enabled** in the source.

HTML written in the page is kept; HTML in a code block is shown as text.

*The code below must not turn into a real input element:*
```html
<input type="text" id="name" name="name" required>
```

+++ Code
~~~
```html
<input type="text" id="name" name="name" required>
```
~~~
+++

## Inline Code
Lorem `ipsum` dolor

+++ Code
```
Lorem `ipsum` dolor
```
+++

## Code Blocks
```javascript
function lorem (ipsum) {
    const languages = 'Supported languages are javascript, json, xml, html, bash, mermaid, plantuml, fsh, ...'
}
```
Supported languages are javascript, json, xml, html, bash, mermaid, plantuml, fsh, ...

+++ Code
~~~
```javascript
function lorem (ipsum) {
    const languages = 'Supported languages are javascript, json, xml, html, bash, mermaid, plantuml, fsh, ...'
}
```
~~~
+++


## Keyboard Keys
Copy with <kbd>Ctrl</kbd> + <kbd>C</kbd>

+++ Code
```
Copy with <kbd>Ctrl</kbd> + <kbd>C</kbd>
```
+++

## Links
[Absolute link to external page](https://wikipedia.org)

[Relative link to internal page](page:extended-markdown-syntax)

+++ Code
```
[Absolute link to external page](https://wikipedia.org)

[Relative link to internal page](page:extended-markdown-syntax)
```
+++

## Lists
### Ordered
1. Lorem ipsum dolor sit amet
1. Consectetur adipiscing elit
1. Morbi vehicula aliquam

+++ Code
```
1. Lorem ipsum dolor sit amet
1. Consectetur adipiscing elit
1. Morbi vehicula aliquam
```
+++

### Unordered
- Lorem ipsum dolor sit amet
- Consectetur adipiscing elit
- Morbi vehicula aliquam

+++ Code
```
- Lorem ipsum dolor sit amet
- Consectetur adipiscing elit
- Morbi vehicula aliquam
```
+++

### .grid-list
- Lorem ipsum dolor sit amet
- Consectetur adipiscing elit
- Morbi vehicula aliquam
{.grid-list}

+++ Code
```
- Lorem ipsum dolor sit amet
- Consectetur adipiscing elit
- Morbi vehicula aliquam
{.grid-list}
```
+++

### .links-list
- [About this site *Subtitle description here*](page:about)
- [Advanced syntax](page:extended-markdown-syntax)
- Morbi vehicula aliquam
{.links-list}

+++ Code
```
- [About this site *Subtitle description here*](page:about)
- [Advanced syntax](page:extended-markdown-syntax)
- Morbi vehicula aliquam
{.links-list}
```
+++


## Table
| Header 1 (aligned left) | Header 2 (centered) | Header 3 (aligned right) |
|:---------|:----------:|---------:|
| Foo      | Bar        | Xyz      |
| Abc      | Def        | 123      |

+++ Code
```
| Header 1 (aligned left) | Header 2 (centered) | Header 3 (aligned right) |
|:---------|:----------:|---------:|
| Foo      | Bar        | Xyz      |
| Abc      | Def        | 123      |
```
+++

`^^` joins a cell to the one above it, and an empty cell at the end of a row (`||`) joins it to the one on its left. `{.dense}` after the table makes it compact.

Stage | Direct Products | ATP Yields
----: | --------------: | ---------:
Glycolysis | 2 ATP ||
^^ | 2 NADH | 3--5 ATP |
Pyruvate oxidation | 2 NADH | 5 ATP |
Citric acid cycle | 2 ATP ||
^^ | 6 NADH | 15 ATP |
^^ | 2 FADH2 | 3 ATP |
**30--32** ATP |||
{.dense}

+++ Code
```
Stage | Direct Products | ATP Yields
----: | --------------: | ---------:
Glycolysis | 2 ATP ||
^^ | 2 NADH | 3--5 ATP |
Pyruvate oxidation | 2 NADH | 5 ATP |
Citric acid cycle | 2 ATP ||
^^ | 6 NADH | 15 ATP |
^^ | 2 FADH2 | 3 ATP |
**30--32** ATP |||
{.dense}
```
+++

## Task Lists
- [x] Checked task item
- [x] Another checked task item
- [ ] Unchecked task item

+++ Code
```
- [x] Checked task item
- [x] Another checked task item
- [ ] Unchecked task item
```
+++

## Collapsible
+++ Visible text
Hidden text
+++

```
+++ Visible text
Hidden text
+++
```

## Footnotes
This sentence[^1] needs a few footnotes.[^2]

[^1]: A string of syntactic words.
[^2]: A useful example sentence.

+++ Code
```
This sentence[^1] needs a few footnotes.[^2]

[^1]: A string of syntactic words.
[^2]: A useful example sentence.
```
+++

