package parse

import (
	"fmt"
	"vcomp/pkg/lex"
)

// AST Nodes
type Node interface {
	TokenLiteral() string
}

type Statement interface {
	Node
	statementNode()
}

type Expression interface {
	Node
	expressionNode()
}

type Program struct {
	Statements []Statement
}

func (p *Program) TokenLiteral() string {
	if len(p.Statements) > 0 {
		return p.Statements[0].TokenLiteral()
	}
	return ""
}

// Statements

type OutStatement struct {
	Token      lex.Token
	Expression Expression // Was Value string, now Expression
}

func (os *OutStatement) statementNode()       {}
func (os *OutStatement) TokenLiteral() string { return os.Token.Literal }

type InStatement struct {
	Token  lex.Token // :in
	Name   string    // var name
	Prompt string    // prompt string
}

func (is *InStatement) statementNode()       {}
func (is *InStatement) TokenLiteral() string { return is.Token.Literal }

// Expressions

type StringLiteral struct {
	Token lex.Token
	Value string
}

func (sl *StringLiteral) expressionNode()      {}
func (sl *StringLiteral) TokenLiteral() string { return sl.Token.Literal }

type Identifier struct {
	Token lex.Token
	Value string
}

func (i *Identifier) expressionNode()      {}
func (i *Identifier) TokenLiteral() string { return i.Token.Literal }

type InfixExpression struct {
	Token    lex.Token // The operator, e.g. +
	Left     Expression
	Operator string
	Right    Expression
}

func (ie *InfixExpression) expressionNode()      {}
func (ie *InfixExpression) TokenLiteral() string { return ie.Token.Literal }

// Parser

type Parser struct {
	l         *lex.Lexer
	curToken  lex.Token
	peekToken lex.Token
	errors    []string
}

func New(l *lex.Lexer) *Parser {
	p := &Parser{l: l, errors: []string{}}
	p.nextToken()
	p.nextToken()
	return p
}

func (p *Parser) nextToken() {
	p.curToken = p.peekToken
	p.peekToken = p.l.NextToken()
}

func (p *Parser) ParseProgram() *Program {
	program := &Program{}
	program.Statements = []Statement{}

	// Expect main
	if p.curToken.Type != lex.IDENT || p.curToken.Literal != "main" {
		p.errors = append(p.errors, fmt.Sprintf("Expected 'main', got %s", p.curToken.Literal))
		return nil
	}

	if !p.expectPeek(lex.LPAREN) {
		return nil
	}
	if !p.expectPeek(lex.RPAREN) {
		return nil
	}
	if !p.expectPeek(lex.LBRACE) {
		return nil
	}

	for p.peekToken.Type != lex.RBRACE && p.peekToken.Type != lex.EOF {
		p.nextToken()
		stmt := p.parseStatement()
		if stmt != nil {
			program.Statements = append(program.Statements, stmt)
		}
	}

	if !p.expectPeek(lex.RBRACE) {
		return nil
	}

	return program
}

func (p *Parser) parseStatement() Statement {
	switch p.curToken.Type {
	case lex.KEYWORD_OUT:
		return p.parseOutStatement()
	case lex.KEYWORD_IN:
		return p.parseInStatement()
	default:
		p.errors = append(p.errors, fmt.Sprintf("Unexpected token in statement: %s", p.curToken.Literal))
		return nil
	}
}

func (p *Parser) parseOutStatement() *OutStatement {
	stmt := &OutStatement{Token: p.curToken}
	p.nextToken() // move past :out to expression start
	stmt.Expression = p.parseExpression()
	return stmt
}

func (p *Parser) parseInStatement() *InStatement {
	// :in Name = "Prompt"
	stmt := &InStatement{Token: p.curToken}

	if !p.expectPeek(lex.IDENT) {
		return nil
	}
	stmt.Name = p.curToken.Literal

	if !p.expectPeek(lex.ASSIGN) {
		return nil
	}

	if !p.expectPeek(lex.STRING) {
		return nil
	}
	stmt.Prompt = p.curToken.Literal

	return stmt
}

// Expression Parsing (Simple Pratt-like or recursive)
// Priority: + is left associative.
// For now, since we only have +, we can just parse left (IDENT/STRING) and look for +
func (p *Parser) parseExpression() Expression {
	left := p.parseTerm()

	// Check if next is +
	for p.peekToken.Type == lex.PLUS {
		p.nextToken() // move to +
		operator := p.curToken.Literal

		p.nextToken() // move to right term
		right := p.parseTerm()

		left = &InfixExpression{
			Token:    lex.Token{Type: lex.PLUS, Literal: operator, Line: p.curToken.Line},
			Left:     left,
			Operator: operator,
			Right:    right,
		}
	}

	return left
}

func (p *Parser) parseTerm() Expression {
	switch p.curToken.Type {
	case lex.STRING:
		return &StringLiteral{Token: p.curToken, Value: p.curToken.Literal}
	case lex.IDENT:
		return &Identifier{Token: p.curToken, Value: p.curToken.Literal}
	default:
		p.errors = append(p.errors, fmt.Sprintf("Expected String or Identifier, got %s", p.curToken.Literal))
		return nil
	}
}

func (p *Parser) expectPeek(t lex.TokenType) bool {
	if p.peekToken.Type == t {
		p.nextToken()
		return true
	} else {
		p.peekError(t)
		return false
	}
}

func (p *Parser) peekError(t lex.TokenType) {
	msg := fmt.Sprintf("expected next token to be %d, got %d instead", t, p.peekToken.Type)
	p.errors = append(p.errors, msg)
}

func (p *Parser) Errors() []string {
	return p.errors
}
