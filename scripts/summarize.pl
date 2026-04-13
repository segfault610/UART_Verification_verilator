#!/usr/bin/perl
use strict;
use warnings;

my $log = $ARGV[0] || "sim/transcript";
die "Usage: perl summarize.pl <log_file>" if !-e $log;

my $pass = 0;
my $fail = 0;
my %bad_inputs;

open(my $fh, '<', $log) or die $!;
while (my $line = <$fh>) {
    if ($line =~ /\[PASS\]/) { $pass++; }
    if ($line =~ /\[FAIL\].*Sent (0x[0-9A-Fa-f]+)/) {
        $fail++;
        $bad_inputs{$1}++;
    }
}
close($fh);

print "\n=================================\n";
print "      UART VERIFICATION REPORT   \n";
print "=================================\n";
print "TOTAL SUCCESSFUL: $pass\n";
print "TOTAL FAILURES  : $fail\n";

if ($fail > 0) {
    print "FAILED INPUT VALUES DETECTED:\n";
    foreach my $val (keys %bad_inputs) {
        print " -> $val (Occurred $bad_inputs{$val} times)\n";
    }
}
print "=================================\n";

