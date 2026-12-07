test :: ()
{
    a = #string DONE
    asdasdasd
    DONE;
}

Macro :: ( caller := #scope_caller ) -> Scope #expand
{
    x := 7;
    scope :: #scope_make( caller );
    #scope_bind( scope )( x );
    return,macro_constant scope;
}

main :: ()
{
    using Macro();

    print( "x is %\n", x );
}
