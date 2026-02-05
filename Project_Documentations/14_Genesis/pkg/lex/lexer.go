package lex

type TokenType int

const (
	EOF TokenType = iota
	IDENT
	LPAREN
	RPAREN
	LBRACE
	RBRACE
	KEYWORD_OUT // :out
	KEYWORD_IN  // :in
	STRING      // "..."
	ASSIGN      // =
	PLUS        // +
)

type Token struct {
	Type    TokenType
	Literal string
	Line    int
}

type Lexer struct {
	input        string
	position     int
	readPosition int
	ch           byte
	line         int
}

func New(input string) *Lexer {
	l := &Lexer{input: input, line: 1}
	l.readChar()
	return l
}

func (l *Lexer) readChar() {
	if l.readPosition >= len(l.input) {
		l.ch = 0
	} else {
		l.ch = l.input[l.readPosition]
	}
	l.position = l.readPosition
	l.readPosition += 1
}

func (l *Lexer) NextToken() Token {
	var tok Token

	l.skipWhitespace()

	switch l.ch {
	case '(':
		tok = newToken(LPAREN, string(l.ch), l.line)
	case ')':
		tok = newToken(RPAREN, string(l.ch), l.line)
	case '{':
		tok = newToken(LBRACE, string(l.ch), l.line)
	case '}':
		tok = newToken(RBRACE, string(l.ch), l.line)
	case 0:
		tok.Literal = ""
		tok.Type = EOF
	case '"':
		tok.Type = STRING
		tok.Literal = l.readString()
		if l.ch == '"' {
			l.readChar()
		}
		tok.Line = l.line
		return tok
	case ':':
		// Check for :out or :in
		ident := l.readIdentifier() // reads :out or :in
		if ident == ":out" {
			tok.Type = KEYWORD_OUT
			tok.Literal = ident
			tok.Line = l.line
			return tok
		} else if ident == ":in" {
			tok.Type = KEYWORD_IN
			tok.Literal = ident
			tok.Line = l.line
			return tok
		}
		// Unknown
		tok = newToken(IDENT, string(l.ch), l.line)
	case '=':
		tok = newToken(ASSIGN, string(l.ch), l.line)
	case '+':
		tok = newToken(PLUS, string(l.ch), l.line)
	default:
		if isLetter(l.ch) {
			tok.Literal = l.readIdentifier()
			tok.Type = IDENT
			tok.Line = l.line
			return tok
		} else {
			tok = newToken(IDENT, string(l.ch), l.line)
		}
	}

	l.readChar()
	return tok
}

func newToken(tokenType TokenType, ch string, line int) Token {
	return Token{Type: tokenType, Literal: ch, Line: line}
}

func (l *Lexer) readString() string {
	position := l.position + 1
	for {
		l.readChar()
		if l.ch == '"' || l.ch == 0 {
			break
		}
	}
	return l.input[position:l.position]
}

func (l *Lexer) readIdentifier() string {
	position := l.position
	for isLetter(l.ch) || l.ch == ':' { // Allow : in identifier for :out
		l.readChar()
	}
	return l.input[position:l.position]
}

func isLetter(ch byte) bool {
	return 'a' <= ch && ch <= 'z' || 'A' <= ch && ch <= 'Z' || ch == '_'
}

func (l *Lexer) skipWhitespace() {
	for l.ch == ' ' || l.ch == '\t' || l.ch == '\n' || l.ch == '\r' {
		if l.ch == '\n' {
			l.line++
		}
		l.readChar()
	}
}

func (l *Lexer) peekChar() byte {
	if l.readPosition >= len(l.input) {
		return 0
	}
	return l.input[l.readPosition]
}
