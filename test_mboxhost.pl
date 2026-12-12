use strict; use warnings; use Test::More tests => 2;
open my $fh, '>', 'mboxhost-test.mbox' or die $!; print {$fh} "From a\@example.com Sat\nFrom b\@example.com Sun\nFrom c\@other.test Mon\n"; close $fh;
my $out = `perl mboxhost.pl mboxhost-test.mbox`; is($? >> 8, 0, 'success'); like($out, qr/example\.com 2\nother\.test 1/, 'hosts'); unlink 'mboxhost-test.mbox';
