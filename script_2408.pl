#!/usr/bin/perl
use strict;
use warnings;

my $log_file = "/workspace/error.log";
my $error_count = 0;
open my $fh, "<", $log_file or die "Cannot open $log_file: $!";
while (my $line = <$fh>) {
    chomp $line;
    if ($line =~ /\bERROR\b/) {
        $error_count++;
    }
}
close $fh;
print "Total ERROR entries found: $error_count\n";