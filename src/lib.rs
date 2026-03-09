use std::env;
use std::ffi::{CString, c_char};

#[unsafe(no_mangle)]
extern "C" fn tickle_env_from_rust() -> *const c_char {
    let mut e = env::vars_os();
    e.next();
    let ret = e.next().unwrap();

    CString::new(ret.1.to_string_lossy().as_bytes()).unwrap().into_raw()
}
