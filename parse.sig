sig parse.

accum_sig pollist, pair, util.

type str_to_lst string -> lst -> o.
type stream_to_lst in_stream -> lst  -> o.
type mstr  string -> lst  -> A -> lst  -> o. 
type col lst  -> string -> o.
type mtch lst -> lst -> B -> lst -> o.
type anm, l, u, d lst -> A -> lst -> o.
type parsenat_aux lst -> lst -> int -> o.
type choice lst -> lst -> A -> lst -> o.
type combine, rds, <*>, lds, *>, <*, <->
    A -> B -> lst -> C -> lst -> o.


type w (lst -> A -> lst -> o) ->
        lst -> A -> lst -> o.
type p (lst -> A -> lst -> o) ->
        lst -> A -> lst -> o.

type many, manyo A -> lst -> lst -> lst -> o.

infixl <*>, <*, *>, <->  5.
type ws lst  -> A -> lst  -> o.
type wso lst  -> A -> lst  -> o.
type n int -> P -> lst -> lst -> lst -> o.
type parsestr (lst -> A -> lst -> o) -> string -> A -> string -> o.
end
