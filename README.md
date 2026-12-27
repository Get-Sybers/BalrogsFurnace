# Balrogs Furnace

Hello, world, in every language that [BalrogsGate](https://github.com/Get-Sybers/BalrogsGate)
has a gate for. This is an ordinary repository that uses BalrogsGate as its CI, and the
place where BalrogsGate is tried out.

| Language | Where |
| --- | --- |
| Go | [`cmd/hello/`](cmd/hello/main.go), [`internal/greeting/`](internal/greeting/greeting.go) |
| Ansible | [`ansible_collections/get_sybers/hello/`](ansible_collections/get_sybers/hello/README.md) |
| Shell | [`bin/hello`](bin/hello), [`test/hello.bats`](test/hello.bats) |
| Container | [`Dockerfile`](Dockerfile), [`docker-bake.hcl`](docker-bake.hcl) |

## Test cases

Each branch `case/<gate>-<mistake>` is this repository with one mistake in it, as somebody
would make it. To run one, open a draft pull request from it, and close it once it has
its result. The gate in its name has to refuse it, and no gate behind that one may start.
A pull request that is green, or red somewhere else, shows a fault of BalrogsGate. None of
them is ever merged. [How BalrogsGate is tested](https://github.com/Get-Sybers/BalrogsGate/blob/main/docs/testing.md)
has the commands, and says how to add a case.

## More

How to greet somebody else is in [the guide](docs/guide.md).
