package main

import (
	"flag"
	"fmt"
	"os"
	"path/filepath"
	"strings"
	"vcomp/pkg/compiler"
	"vcomp/pkg/gen"
	"vcomp/pkg/lex"
	"vcomp/pkg/parse"
)

func main() {
	// Parse Flags
	outputPtr := flag.String("o", "", "Output binary filename")
	platformPtr := flag.String("platform", "x86", "Target platform (x86, arm)")
	flag.Usage = func() {
		fmt.Fprintf(os.Stderr, "Usage: %s [options] <file.lin>\n", os.Args[0])
		flag.PrintDefaults()
	}
	flag.Parse()

	// Parse Position Args
	args := flag.Args()
	if len(args) < 1 {
		flag.Usage()
		os.Exit(1)
	}
	inputFile := args[0]

	// Determine output filename if not provided
	outputFile := *outputPtr
	if outputFile == "" {
		base := filepath.Base(inputFile)
		ext := filepath.Ext(base)
		outputFile = strings.TrimSuffix(base, ext)
		// Default to 'a.out' behavior or filename without extension?
		// Compiler usually output to a.out if not specified,
		// but go build uses directory name.
		// Let's use base name.
		if outputFile == "" {
			outputFile = "a.out"
		}
	}

	// Read Source
	data, err := os.ReadFile(inputFile)
	if err != nil {
		fmt.Printf("Error reading file: %s\n", err)
		os.Exit(1)
	}

	// Frontend: Source -> IR
	input := string(data)
	l := lex.New(input)
	p := parse.New(l)
	program := p.ParseProgram()

	if len(p.Errors()) > 0 {
		fmt.Println("Parser Errors:")
		for _, msg := range p.Errors() {
			fmt.Println("\t" + msg)
		}
		os.Exit(1)
	}

	g := gen.New(program)
	irCode := g.Generate()

	// Backend: IR -> Binary
	err = compiler.Compile(irCode, outputFile, *platformPtr)
	if err != nil {
		fmt.Printf("Compilation failed: %s\n", err)
		os.Exit(1)
	}

	// fmt.Printf("Successfully compiled '%s' to '%s'\n", inputFile, outputFile)
}
