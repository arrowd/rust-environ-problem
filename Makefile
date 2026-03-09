LIBDIR=	./target/debug/

all:
	cargo build
	cc -lrustlib -L${LIBDIR} -pthread \
		-shared -Wl,--no-undefined \
		-o ${LIBDIR}/libclib.so \
		clib.c
	cc -lclib -L${LIBDIR} \
		-Wl,-rpath=${LIBDIR} \
		-o prog \
		prog.c
