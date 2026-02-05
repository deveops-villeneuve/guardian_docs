; ModuleID = 'lineuve'
source_filename = "lineuve"

@str.2 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@str.0 = private unnamed_addr constant [19 x i8] c"Coloque seu nome: \00", align 1
@str.1 = private unnamed_addr constant [14 x i8] c"Hello World: \00", align 1
@.fmt_str = private unnamed_addr constant [3 x i8] c"%s\00", align 1

declare i32 @printf(i8*, ...)
declare i8* @read_input(i8*)
declare i8* @str_concat(i8*, i8*)

define i32 @main() {
entry:
  %reg.1 = call i8* @read_input(i8* getelementptr inbounds ([19 x i8], [19 x i8]* @str.0, i32 0, i32 0))
  %reg.2 = call i8* @str_concat(i8* getelementptr inbounds ([14 x i8], [14 x i8]* @str.1, i32 0, i32 0), i8* %reg.1)
  %reg.3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.fmt_str, i32 0, i32 0), i8* %reg.2)
  %reg.4 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([3 x i8], [3 x i8]* @.fmt_str, i32 0, i32 0), i8* getelementptr inbounds ([2 x i8], [2 x i8]* @str.2, i32 0, i32 0))
  ret i32 0
}
