group "default" {
  targets = ["hello"]
}

target "hello" {
  context = "."
}
