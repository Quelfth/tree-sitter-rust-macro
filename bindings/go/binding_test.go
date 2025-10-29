package tree_sitter_rust_macro_test

import (
	"testing"

	tree_sitter "github.com/tree-sitter/go-tree-sitter"
	tree_sitter_rust_macro "github.com/quelfth/tree-sitter-rust-macro/bindings/go"
)

func TestCanLoadGrammar(t *testing.T) {
	language := tree_sitter.NewLanguage(tree_sitter_rust_macro.Language())
	if language == nil {
		t.Errorf("Error loading RustMacro grammar")
	}
}
