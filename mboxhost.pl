use strict; use warnings;
my $path = shift @ARGV // die "usage: perl mboxhost.pl <mbox>\n"; open my $fh, '<', $path or die "$path: $!\n"; my %count;
while (my $line = <$fh>) { next unless $line =~ /^From\s+[^\s@]+@([^\s>]+)/; $count{lc $1}++; } for my $host (sort keys %count) { print "$host $count{$host}\n"; }
