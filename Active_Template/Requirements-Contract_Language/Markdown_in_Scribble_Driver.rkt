#lang scribble/manual
@(require scribble/markdown)

@title{Scribble with an embedded Markdown snippet}

This is regular Scribble text. Below, the content inside @tt{@markdown{...}}
is parsed as Markdown and spliced into the document:

@markdown{
# Markdown heading (h1)

- List item A
- List item B
- **Bold**, *italic*, and `code`.

A code block:

```racket
(define (square x) (* x x))
}