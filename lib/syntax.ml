type name = string
type ptype =
  | Int32

type binop =
  | Add
  | Sub
  | Mul
  | Div

type expr =
  | Binop of binop * expr * expr                        (* e1 op e2 *)
  | If    of expr * expr * expr                         (* if e1 { e2 } else { e3 } *)
  | Fn    of name * ptype option * ptype option * expr  (* fn(x: T1) T2 { e } *)
  | Call  of expr * expr                                (* e1(e2) *)

type pmodule_item =
  | Decl of name * ptype option * expr

type pmodule = pmodule_item list

