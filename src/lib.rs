use std::env;

#[unsafe(no_mangle)]
extern "C" fn tickle_env_from_rust() {
    env::vars_os();
}
