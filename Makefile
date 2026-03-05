all:
	cargo build
	cc -lrustlib -L./target/debug/ -pthread \
		-shared -Wl,--no-undefined \
		clib.c
