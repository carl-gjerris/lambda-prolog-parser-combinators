module parse.
accumulate util.


type col_aux lst -> string -> o.
col_aux nl "".
col_aux (Hd ** Tl) Acc :- col_aux Tl Acc', Acc is Hd ^ Acc'.

col L Res :- col_aux L Res.


stream_to_lst I nl :- eof I, !.
stream_to_lst I (H ** Tl) :- input I 1 H, stream_to_lst I Tl.

str_to_lst St L :- open_string St I, stream_to_lst I L.

mtch nl Inp nl Inp.
mtch (Hd ** Pat) (Hd ** Inp) (Hd ** Pat) L :- mtch Pat Inp _ L.

mstr S I S I' :- str_to_lst S Sl, mtch Sl I _ I'. 

wso (Hd ** Inp) _ R :- (Hd = " "; Hd = "\t", Hd = "\n"), !, ws Inp _ R.

ws I E R :- many (" " <-> "\t" <-> "\n") I E R.
wso I (H ** T) R :- ((" " <-> "\t" <-> "\n") <*> ws) I (H # T) R.

ws I _ R :- wso I _ R, !.
ws R _ R.

many Parser Inp (Hd ** Tl) Rest :- 
    Parser Inp Hd Inp', !, many Parser Inp' Tl Rest.

many _ Inp nl Inp.
p Prse Inp P Rest :- ("(" *> Prse <* ")") Inp P Rest.


w Prse Inp P Rest :- (ws *> Prse <* ws) Inp P Rest.


combine P Q I (L # R) I' :-
    P I L I'', 
    Q I'' R I'.

((P: string) <*> Q) I Res I' :- ((mstr P) <*> Q) I Res I'.
(P <*> (Q: string)) I Res I' :- (P <*> (mstr Q)) I Res I'.
(P <*> Q) I Res I' :- combine P Q I Res I'.

lds P Q I Res I' :-
    P I _ I'', 
    Q I'' Res I'.

((P: string) *> Q) I Res I' :- ((mstr P) *> Q) I Res I'.
(P *> (Q: string)) I Res I' :- (P *> (mstr Q)) I Res I'.
(P *> Q) I Res I' :- lds P Q I Res I'.

rds P Q I Res I' :-
    P I Res I'', 
    Q I'' _ I'.

((P : string) <* Q) I Res I' :- ((mstr P) <* Q) I Res I'.
(P <* (Q: string)) I Res I' :- rds P (mstr Q) I Res I'.

(P <* Q) I Res I' :- rds P Q I Res I'.

choice (Prse ** Parsers) Inp P Res :- 
                      Prse Inp P Res;
                      choice Parsers Inp P Res.


n 0 _ Inp nl Inp :- !.
n I (P: string) Inp E Inp' :- n I (mstr P) Inp E Inp', !.
n I P Inp (Hd ** Tl) Inp' :-
    P Inp Hd Inp'',
    I' is I - 1, 
    n I' P Inp'' Tl Inp'.

((P: string) <-> Q) Inp E Res :- ((mstr P) <-> Q) Inp E Res.
(P <-> (Q: string)) Inp E Res :- (P <-> (mstr Q)) Inp E Res.
(P <-> Q) Inp E Res :- choice (P ** Q ** nl) Inp E Res.

parsestr P Inpstr Res Strrest :-
                         str_to_lst Inpstr Lst,
                         P Lst Res Lst', 
                         col Lst' Strrest.




isp Parser Punc I E I' :- 
    combine (many (Parser <*> Punc)) Parser
    I (L # Last) I', 
    zip Els _ L,
    append Els (Last ** nl) E.
    
u (Hd ** Tl) Hd Tl :- uc Hd.
l (Hd ** Tl) Hd Tl :- lc Hd.
d (Hd ** Tl) Hd Tl :- digit Hd.
anm I E I' :- (u <-> l <-> d) I E I'.

%
%parsenat_aux (Hd ** Tl) Rest Acc I :-
%    digit Hd,
%    parsenat_aux Tl (Hd ** Acc) I, !.
%
%parsenat_aux Res Res Acc I :- col Acc Acc',
%                              Is = Acc' ^ ".",
%                              string_to_term Is I.
%
%type parsenat list string -> A -> list string -> o.
%type parsedec list string -> A -> list string -> o.
%parsenat L Res I :- parsenat_aux L Res nl I.
%
%parsedec L Res' D :- parsenat L Res B, 
%                     term_to_string I Is,
%                     Res = "."  **  Tl,
%                     parsenat Tl Res' A,
%                     St is B ^ "." ^ A ^ ".",
%                     string_to_term St D.
%
%
end 
