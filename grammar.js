/**
 * @file Rust parser for function-style macro invocations.
 * @author Quelfth <quelfth@gmail.com>
 * @license MIT
 */

/// <reference types="tree-sitter-cli/dsl" />
// @ts-check

module.exports = grammar({
  name: "rust_macro",

  rules: {
    // TODO: add the actual grammar rules
    source_file: $ => "hello"
  }
});
