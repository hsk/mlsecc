all: p1 p2 p3 p4
p%:
	cd v$*; menhir --infer parser.mly
	cd v$*; rm parser.mli
	cd v$*; ocamllex lexer.mll
	cd v$*; ocamlc parser.ml lexer.ml main.ml -o ../p4dcc
	cd v$*; rm parser.ml lexer.ml *.cm*
	bash tests/all.sh $*

t%:
	cd v$*; menhir --infer parser.mly
	cd v$*; rm parser.mli
	cd v$*; ocamllex lexer.mll
	cd v$*; ocamlc parser.ml lexer.ml main.ml -o ../p4dcc
	cd v$*; rm parser.ml lexer.ml *.cm*
	bash tests/run.sh 0$* $*
s%:
	cd v$*; menhir --infer parser.mly
	cd v$*; rm parser.mli
	cd v$*; ocamllex lexer.mll
	cd v$*; ocamlc parser.ml lexer.ml main.ml -o ../p4dcc
	cd v$*; rm parser.ml lexer.ml *.cm*
	mkdir -p tests/tmp
	./p4dcc < c/main$*.c > tests/tmp/a.s
	gcc -s -Wl,-z,noexecstack tests/tmp/a.s -o p4dcc
	bash tests/all.sh $*
	./p4dcc < c/main$*.c > tests/tmp/a.s
	gcc -s -Wl,-z,noexecstack tests/tmp/a.s -o p4dcc
	bash tests/all.sh $*

clean:
	rm -rf v*/p*.ml v*/*.mli v*/p4dcc*
	rm -f v*/main*.s
	rm -rf p4dcc*
	rm -rf tests/tmp

diff:
	diff -qr v01 v02 > diff.txt ; echo "" >> diff.txt
	diff -qr v02 v03 >> diff.txt ; echo "" >> diff.txt
	diff -qr v03 v04 >> diff.txt ; echo "" >> diff.txt
	diff -qr v04 v05 >> diff.txt ; echo "" >> diff.txt
	diff -qr v05 v06 >> diff.txt ; echo "" >> diff.txt
	diff -qr v06 v07 >> diff.txt ; echo "" >> diff.txt
	diff -qr v07 v08 >> diff.txt ; echo "" >> diff.txt
	diff -qr v08 v09 >> diff.txt ; echo "" >> diff.txt
	diff -qr v09 v10 >> diff.txt ; echo "" >> diff.txt
	diff -qr v10 v11 >> diff.txt ; echo "" >> diff.txt
	diff -qr v11 v12 >> diff.txt ; echo "" >> diff.txt
	diff -qr v12 v13 >> diff.txt ; echo "" >> diff.txt
	diff -qr v13 v14 >> diff.txt ; echo "" >> diff.txt
	diff -qr v14 v15 >> diff.txt ; echo "" >> diff.txt
	diff -qr v15 v16 >> diff.txt ; echo "" >> diff.txt
	diff -qr v16 v17 >> diff.txt ; echo "" >> diff.txt
	diff -qr v17 v18 >> diff.txt ; echo "" >> diff.txt
	diff -qr v18 v19 >> diff.txt ; echo "" >> diff.txt
	diff -qr v19 v20 >> diff.txt ; echo "" >> diff.txt
	diff -qr v20 v21 >> diff.txt ; echo "" >> diff.txt
	diff -qr v21 v22 >> diff.txt ; echo "" >> diff.txt
	diff -qr v22 v23 >> diff.txt ; echo "" >> diff.txt
	diff -qr v23 v24 >> diff.txt ; echo "" >> diff.txt
	diff -qr v24 v25 >> diff.txt ; echo "" >> diff.txt
	diff -qr v25 v26 >> diff.txt ; echo "" >> diff.txt
	diff -qr v26 v27 >> diff.txt ; echo "" >> diff.txt
	diff -qr v27 v28 >> diff.txt ; echo "" >> diff.txt
	diff -qr v28 v29 >> diff.txt ; echo "" >> diff.txt
	diff -qr v29 v30 >> diff.txt ; echo "" >> diff.txt
	diff -qr v30 v31 >> diff.txt ; echo "" >> diff.txt
	diff -qr v31 v32 >> diff.txt ; echo "" >> diff.txt
	diff -qr v32 v33 >> diff.txt ; echo "" >> diff.txt

	@awk ' \
	/Files/ { \
	  split($$4, b, "/"); \
	  ver  = b[1]; \
	  file = b[2]; \
	  line = line " " file; \
	  current_ver = ver; \
	  next; \
	} \
	/^$$/ { \
	  if (line != "" && current_ver != "") { \
	    print "- " current_ver line; \
	  } \
	  line=""; current_ver=""; \
	  next; \
	} \
	END { \
	  if (line != "" && current_ver != "") { \
	    print current_ver line; \
	  } \
	}' diff.txt > diff.md
	rm diff.txt

spec%:
	cat ../main$*.c | grep "//" | python3 strip_comment.py > v$*/spec.md

start:
	docker run --platform linux/amd64 -it -v "$$(pwd)":/home/user -w /home/user debian-gcc
build:
	docker build --platform linux/amd64 -t debian-gcc .
