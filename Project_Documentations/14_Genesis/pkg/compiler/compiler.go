package compiler

import (
	"fmt"
	"os"
	"os/exec"
)

func Compile(ir string, outputFilename string, platform string) error {
	// Determine Target Triple and Linker
	var triple string
	var linker string

	switch platform {
	case "x86", "amd64", "":
		triple = "x86_64-pc-linux-gnu"
		linker = "gcc"
	case "arm", "arm64", "aarch64":
		triple = "aarch64-linux-gnu"
		linker = "aarch64-linux-gnu-gcc"
	default:
		return fmt.Errorf("unsupported platform: %s", platform)
	}

	// 1. Write IR to a temporary .ll file
	tmpIRFile := "temp_ir.ll"
	err := os.WriteFile(tmpIRFile, []byte(ir), 0644)
	if err != nil {
		return fmt.Errorf("failed to write IR file: %w", err)
	}
	defer os.Remove(tmpIRFile)

	// 2. Write Runtime to a temporary .c file
	tmpRuntimeFile := "temp_runtime.c"
	err = os.WriteFile(tmpRuntimeFile, []byte(RuntimeCSource), 0644)
	if err != nil {
		return fmt.Errorf("failed to write runtime file: %w", err)
	}
	defer os.Remove(tmpRuntimeFile)

	// 3. Compile IR to Assembly with llc
	tmpAsmFile := "temp.s"
	// llc -mtriple=<triple> -relocation-model=pic temp_ir.ll -o temp.s
	llcCmd := exec.Command("llc", "-mtriple="+triple, "-relocation-model=pic", tmpIRFile, "-o", tmpAsmFile)
	if output, err := llcCmd.CombinedOutput(); err != nil {
		return fmt.Errorf("llc failed: %s: %w", string(output), err)
	}
	defer os.Remove(tmpAsmFile)

	// 4. Compile Assembly and Runtime with GCC/Linker
	// linker temp.s temp_runtime.c -o outputFilename
	gccCmd := exec.Command(linker, tmpAsmFile, tmpRuntimeFile, "-o", outputFilename)
	if output, err := gccCmd.CombinedOutput(); err != nil {
		return fmt.Errorf("linker (%s) failed: %s: %w", linker, string(output), err)
	}

	return nil
}
