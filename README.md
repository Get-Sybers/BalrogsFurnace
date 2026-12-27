# Balrogs Furnace

Testing ground for [BalrogsGate](https://github.com/Get-Sybers/BalrogsGate), the
central CI of Get-Sybers. What BalrogsGate gives to other repositories is tried here,
in a repository of its own that calls it as any other does.

| Where | What |
| --- | --- |
| [`tests/*.rb`](tests/) | The tests of BalrogsGate. Each one runs against a checkout of it |
| [`tests/gomodule/`](tests/gomodule/), [`tests/images/`](tests/images/), [`tests/collections/`](tests/collections/) | Small projects that its gates are run on |
| [`.github/workflows/ci.yml`](.github/workflows/ci.yml) | Calls the gates of BalrogsGate in their order, then runs its tests, then every technology gate |

## Running the tests

```bash
BALROGSGATE=../BalrogsGate .github/scripts/test.sh            # all of them, four at a time
BALROGSGATE=../BalrogsGate .github/scripts/test.sh gates changes
```

They need Ruby, Go, Git, `jq`, `yq`, and the pinned Ansible from BalrogsGate's
`ansible_collections/get_sybers/pre_commit/requirements.txt`. One needs Docker, and says
so when it did not run.

On GitHub the tests run against one commit of BalrogsGate: start the workflow `CI` by hand
and name a branch, a tag or a commit in `gate`. Without one it is the branch that
`ci.yml` names.
