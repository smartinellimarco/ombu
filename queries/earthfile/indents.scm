; From Helix (MPL-2.0).

(target) @indent @extend

[
  (for_command)
  (if_command)
  (try_command)
  (wait_command)
  (with_docker_command)
] @indent

; Until they have their END they go on
(ERROR
  [
    "FOR"
    "IF"
    "TRY"
    "WAIT"
    "WITH DOCKER"
  ] @indent @extend)

; The lines a command goes on in
[
  (build_command)
  (copy_command)
  (entrypoint_command)
  (env_command)
  (run_command)
  (save_artifact_command)
  (save_image_command)
] @indent

[
  "CATCH"
  "ELSE"
  "ELSE IF"
  "END"
  "FINALLY"
] @outdent
