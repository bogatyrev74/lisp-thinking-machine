# A thinking machine in Lisp

**Full article (German): [bogatyrev.de/thinking.html](https://bogatyrev.de/thinking.html)**

An experiment without statistics: knowledge is a tree whose nodes contain executable Lisp. Code and data are the
same thing, so the machine can run its knowledge and change it at run time.

```
sudo apt install sbcl
sbcl --script mind.lisp              # a node contains (+ 40 2) and runs it
sbcl --script vegetables_mind.lisp   # properties are checked by rules in the node
sbcl --script main.lisp              # the knowledge is loaded from data.lisp
```

Every answer can be traced back to a readable rule. An onion is bitter but not poisonous, and here this is an
exact Boolean expression, not a probability. After each hit the score of the node grows.

It is a sketch: `main.lisp` simply chains its nodes, and the score does not rearrange the tree yet. Rules from
`data.lisp` are executed with `eval`, so only load files you trust.

## License

[MIT](LICENSE) · Alexander Bogatyrev · [bogatyrev.de](https://bogatyrev.de)
