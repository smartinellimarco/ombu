[
  (fmrule)
  (let_exp)
  (local_dec)
  (mrule)
] @local.scope

(fmrule
  args: (vid_pat
    (longvid
      .
      (vid) @local.definition.variable.parameter
      .)))

(mrule
  .
  (vid_pat
    (longvid
      .
      (vid) @local.definition.variable
      .)))

(vid_exp
  (longvid
    .
    (vid) @local.reference))

(app_exp
  .
  (vid_exp
    (longvid
      (vid) @_)))
