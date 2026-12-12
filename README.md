# mboxhost

A mailbox export can hide which sending hosts dominate it. mboxhost counts domains from mbox envelope lines.

```
perl mboxhost.pl mailbox.mbox
```

```
example.com 2
other.test 1
```

## How it works

mboxhost scans local mbox text for envelope lines, extracts the host after each sender address, lowercases it, and prints a sorted count for each host. The file stays local while the report is produced.

```
perl test_mboxhost.pl
```

Core Perl modules only.

Further work is tracked in [ROADMAP.md](ROADMAP.md).
