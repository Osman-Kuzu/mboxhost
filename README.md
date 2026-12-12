# mboxhost

A mailbox export can hide which sending hosts dominate it. mboxhost counts domains from mbox envelope lines.

```
perl mboxhost.pl mailbox.mbox
```

```
example.com 2
other.test 1
```

It reads local mbox text only and prints lowercased host counts. It does not send or fetch mail.

```
perl test_mboxhost.pl
```

Core Perl modules only.

What is not built yet is in [ROADMAP.md](ROADMAP.md): RFC 4155 edge cases, escaped From lines, and message-size summaries.
