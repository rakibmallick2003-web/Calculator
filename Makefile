calc: calc.l calc.y
	bison -d calc.y
	flex calc.l
	gcc lex.yy.c calc.tab.c -o calc -lm

clean:
	rm -f calc lex.yy.c calc.tab.c calc.tab.h
