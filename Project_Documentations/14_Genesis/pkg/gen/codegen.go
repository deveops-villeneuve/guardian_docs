package gen

import (
	"fmt"
	"strings"
	"vcomp/pkg/parse"
)

type Generator struct {
	program *parse.Program
	strings map[string]string // Content -> ID (@str.0)
	strCnt  int
	regCnt  int
	output  strings.Builder

	// Symbol table: VarName -> Register Name (e.g. "%1")
	// Since LLVM IR is SSA, this implies we don't support re-assignment easily
	// without 'alloca', but for this simple example (initialize once),
	// direct register mapping works.
	// If :in var = ... is just initialization, this is fine.
	symbols map[string]string
}

func New(program *parse.Program) *Generator {
	return &Generator{
		program: program,
		strings: make(map[string]string),
		symbols: make(map[string]string),
		regCnt:  1, // Start registers at 1? named ones are better but unnamed are %1
	}
}

func (g *Generator) nextReg() string {
	r := fmt.Sprintf("%%reg.%d", g.regCnt)
	g.regCnt++
	return r
}

func (g *Generator) Generate() string {
	// First pass: Body generation
	var bodyBuilder strings.Builder

	bodyBuilder.WriteString("define i32 @main() {\n")
	bodyBuilder.WriteString("entry:\n")

	for _, stmt := range g.program.Statements {
		g.genStatement(stmt, &bodyBuilder)
	}

	bodyBuilder.WriteString("  ret i32 0\n")
	bodyBuilder.WriteString("}\n")

	// Emit Headers
	g.output.WriteString("; ModuleID = 'lineuve'\n")
	g.output.WriteString("source_filename = \"lineuve\"\n\n")

	// Emit String Constants
	for content, id := range g.strings {
		llvmStr, validLen := convertToLLVMString(content)
		strLen := validLen + 1
		g.output.WriteString(fmt.Sprintf("@%s = private unnamed_addr constant [%d x i8] c\"%s\\00\", align 1\n", id, strLen, llvmStr))
	}

	// Emit Format string for Printf
	g.output.WriteString("@.fmt_str = private unnamed_addr constant [3 x i8] c\"%s\\00\", align 1\n")

	g.output.WriteString("\n")

	// Emit Externs
	g.output.WriteString("declare i32 @printf(i8*, ...)\n")
	g.output.WriteString("declare i8* @read_input(i8*)\n")
	g.output.WriteString("declare i8* @str_concat(i8*, i8*)\n\n")

	// Emit Main
	g.output.WriteString(bodyBuilder.String())

	return g.output.String()
}

func (g *Generator) genStatement(stmt parse.Statement, sb *strings.Builder) {
	switch s := stmt.(type) {
	case *parse.InStatement:
		// :in Name = "Prompt"
		// 1. Get Prompt String Ptr
		promptPtr := g.getConstantStringPtr(s.Prompt)

		// 2. Call read_input
		resReg := g.nextReg()
		sb.WriteString(fmt.Sprintf("  %s = call i8* @read_input(i8* %s)\n", resReg, promptPtr))

		// 3. Store in symbol table
		g.symbols[s.Name] = resReg

	case *parse.OutStatement:
		// :out Expr
		// 1. Evaluate Expr -> resultReg (i8*)
		valReg := g.genExpression(s.Expression, sb)

		// 2. Call printf("%s", valReg)
		// printf expects variadic.
		callReg := g.nextReg()
		// Get pointer to format string
		// i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.fmt_str, i32 0, i32 0)
		fmtPtr := "getelementptr inbounds ([3 x i8], [3 x i8]* @.fmt_str, i32 0, i32 0)"

		sb.WriteString(fmt.Sprintf("  %s = call i32 (i8*, ...) @printf(i8* %s, i8* %s)\n",
			callReg, fmtPtr, valReg))
	}
}

func (g *Generator) genExpression(expr parse.Expression, sb *strings.Builder) string {
	switch e := expr.(type) {
	case *parse.StringLiteral:
		// Return pointer to constant string
		return g.getConstantStringPtr(e.Value)

	case *parse.Identifier:
		// Lookup variable
		if reg, ok := g.symbols[e.Value]; ok {
			return reg
		}
		// Fallback/Error (should return nice error but panic for now or return compilation error)
		return "null"

	case *parse.InfixExpression:
		if e.Operator == "+" {
			leftReg := g.genExpression(e.Left, sb)
			rightReg := g.genExpression(e.Right, sb)

			resReg := g.nextReg()
			sb.WriteString(fmt.Sprintf("  %s = call i8* @str_concat(i8* %s, i8* %s)\n", resReg, leftReg, rightReg))
			return resReg
		}
	}
	return "null"
}

func (g *Generator) getConstantStringPtr(s string) string {
	id := g.registerString(s)
	_, validLen := convertToLLVMString(s)
	strLen := validLen + 1
	// return: getelementptr ([N x i8], [N x i8]* @id, i64 0, i64 0)
	// Cast to i8* is implicit in LLVM 'getelementptr' if we use it as i8* argument?
	// No, getelementptr returns a pointer. But the type [N x i8]* decays or needs GEP.
	// We return the GEP string expression directly.
	return fmt.Sprintf("getelementptr inbounds ([%d x i8], [%d x i8]* @%s, i32 0, i32 0)", strLen, strLen, id)
}

func (g *Generator) registerString(s string) string {
	if id, ok := g.strings[s]; ok {
		return id
	}
	id := fmt.Sprintf("str.%d", len(g.strings))
	g.strings[s] = id
	return id
}

func convertToLLVMString(s string) (string, int) {
	// Returns llvm string and the VALID length in bytes (minus escapes)
	var sb strings.Builder
	length := 0
	for i := 0; i < len(s); i++ {
		b := s[i]
		if b == '\\' && i+1 < len(s) {
			if s[i+1] == 'n' {
				sb.WriteString("\\0A")
				length++ // 1 byte
				i++
				continue
			}
		}
		sb.WriteByte(b)
		length++
	}
	return sb.String(), length
}
