# Balrogs Furnace

Hello, world, in every technology that a stage of [BalrogsGate](https://github.com/Get-Sybers/BalrogsGate)
knows. This is an ordinary repository that uses BalrogsGate as its CI, and the
place where BalrogsGate is tried out.

| Language | Where |
| --- | --- |
| Go | [`cmd/hello/`](cmd/hello/main.go), [`internal/greeting/`](internal/greeting/greeting.go) |
| Ansible | [`ansible_collections/get_sybers/hello/`](ansible_collections/get_sybers/hello/README.md) |
| Shell | [`bin/hello`](bin/hello), [`test/hello.bats`](test/hello.bats) |
| Container | [`Dockerfile`](Dockerfile), [`docker-bake.hcl`](docker-bake.hcl) |

## Test cases

Each branch `case/<stage>-<mistake>` is this repository with one mistake in it, as somebody
would make it. The stage in its name has to refuse it, and no stage behind that one may start.
[`cases.yml`](.github/workflows/cases.yml) runs all of them when BalrogsGate has a new release, and `main` with them. To run them by hand:

```bash
gh workflow run cases.yml --repo Get-Sybers/BalrogsFurnace
```

It is green when every mistake was refused as it has to be. The runs of the cases themselves are
red, and that is right. None of them is ever merged.
[How BalrogsGate is tested](https://github.com/Get-Sybers/BalrogsGate/blob/main/docs/testing.md)
says how to run one alone, and how to add a case.

## More

How to greet somebody else is in [the guide](docs/guide.md).
