.include "config.mk"

n = autocert
v != git describe | sed s/^v//
d = $n-$v

install:
	install -o root -g bin -m 0755 $n ${PREFIX}/bin/$n
	install -o root -g wheel -m 0644 $n.1 ${MANPREFIX}/man1/$n.1
	install -o root -g wheel -m 0644 $n.5 ${MANPREFIX}/man5/$n.5
	makewhatis -d ${MANPREFIX} ${MANPREFIX}/man1/$n.1 ${MANPREFIX}/man5/$n.5

uninstall:
	rm -f ${PREFIX}/bin/$n ${MANPREFIX}/man1/$n.1 ${MANPREFIX}/man5/$n.5
	makewhatis -u ${MANPREFIX} ${MANPREFIX}/man1/$n.1 ${MANPREFIX}/man5/$n.5

clean:
	rm -f $n-$v.tar.gz

dist: clean
	mkdir "$n-$v"
	echo $v > "$n-$v"/VERSION
	cp -a README LICENSE Makefile config.mk autocert autocert.[0-9] "$n-$v"
	pax -w "$n-$v" | gzip > "$n-$v".tar.gz
	rm -rf "$n-$v"

.PHONY: install uninstall clean dist
