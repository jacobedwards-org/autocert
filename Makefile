.include "config.mk"

n = autocert

install:
	install -o root -g bin -m 0755 $n ${PREFIX}/bin/$n
	install -o root -g wheel -m 0644 $n.1 ${MANPREFIX}/man1/$n.1
	install -o root -g wheel -m 0644 $n.5 ${MANPREFIX}/man5/$n.5
	makewhatis -d ${MANPREFIX} ${MANPREFIX}/man1/$n.1 ${MANPREFIX}/man5/$n.5

uninstall:
	rm -f ${PREFIX}/bin/$n ${MANPREFIX}/man1/$n.1 ${MANPREFIX}/man5/$n.5
	makewhatis -u ${MANPREFIX} ${MANPREFIX}/man1/$n.1 ${MANPREFIX}/man5/$n.5

.PHONY: install uninstall
