target "a" {
  dockerfile-inline = <<EOT
FROM b
^^^^ @dockerfile
EOT
}
