const char* tickle_env_from_rust(void);

const char* foo(void)
{
    return tickle_env_from_rust();
}
