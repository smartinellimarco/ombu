(fun_dec
  (fvalbind
    .
    (fmrule
      name: (_) @name))) @definition.function

(datatype_dec
  (datbind
    name: (tycon) @name)) @definition.type

(type_dec
  (typbind
    name: (tycon) @name)) @definition.type

(structure_strdec
  (strbind
    name: (strid) @name)) @definition.module

(signature_sigdec
  (sigbind
    name: (sigid) @name)) @definition.interface

(conbind
  name: (vid) @name) @definition.constant

(theorem_dec
  name: (vid) @name) @definition.function

(definition_dec
  name: (vid) @name) @definition.function

(notation_dec
  "Type"
  name: (vid) @name) @definition.type

(theory_dec
  name: (strid) @name) @definition.module
