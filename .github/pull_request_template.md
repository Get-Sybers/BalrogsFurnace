<!-- A test case for BalrogsGate: this repository with one mistake in it. Open it as a draft, and close it once it has its result. It is never merged. -->

## The mistake

<!-- One sentence: what somebody got wrong. Only this one, so that nothing else can turn the run red. -->

## What has to happen

| | |
| --- | --- |
| Refused by | <!-- screen, lint, go, ansible, shell or image; or: nothing, it has to be green --> |
| Because | <!-- what the log of that gate has to say --> |
| BalrogsGate at | main <!-- or the branch that ci.yml names, for a change that is not merged yet --> |

## Checklist

- [ ] The branch is `case/<gate>-<mistake>`, and this is a draft.
- [ ] Its commit message ends with `Refused-because:` and what the log of the gate says.
- [ ] A key or a password in it is made up and opens nothing.

<!--
Once it has run, write the result in a comment: the gate that is red, whether anything behind it has started, and the
reason in its log. An edit of this text starts the run again, and a tick in a box is one.
-->
