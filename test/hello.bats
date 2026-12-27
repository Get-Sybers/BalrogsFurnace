#!/usr/bin/env bats

# shellcheck disable=SC2154 # bats sets BATS_TEST_DIRNAME
setup() {
  hello="$BATS_TEST_DIRNAME/../bin/hello"
  bats_load_library bats-support
  bats_load_library bats-assert
}

@test "it greets the world" {
  run "$hello"
  assert_success
  assert_output "Hello, world"
}

@test "it greets a name of several words" {
  run "$hello" Ada Lovelace
  assert_success
  assert_output "Hello, Ada Lovelace"
}
