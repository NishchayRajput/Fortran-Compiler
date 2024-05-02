bison -d assignment3.y 
flex assignment3.l
gcc lex.yy.c assignment3.tab.c 
./a.out Input.txt > Output.txt
cat Output.txt
