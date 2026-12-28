#Run using 'perl' in command line
use strict;
use warnings;

use diagnostics;

use Path::Tiny; # Filepath utility.
use autodie;    # some sort of error handling close.
use feature 'try';
use feature 'say';

my $directory = path("/home/nathan/Projects/AOC2026-nathub-repo/AOC_2");
my $file = $directory->child("puzzleinput.txt"); #example1.txt , example2.txt, example3.txt, puzzleinput.txt

# The template we iterate through "roygbvroygbvroygbv..."
my @template = split(//,'roygbv');
my $templateLength = scalar(@template);
my $templateIndex = 0;

my $fileContents = $file->slurp_utf8();

#Input text
my @input = split(//, $fileContents);
#my $inputLength = scalar(@input);
my $inputIndex = 0;
@input = grep(!/\s/, @input); #excludes whitespace (and newline) characters.

print join(", ",@template) . "\n";
print $templateLength . "\n";
print $templateIndex . "\n";

print join(", ",@input) . "\n";
#print $inputLength . "\n";
#print $inputIndex . "\n";

my $distance_travelled = 0;
foreach my $in (@input) {

	do {
		$templateIndex++;
		$distance_travelled++;
		if($templateIndex >= $templateLength) { $templateIndex -= $templateLength;}
		say "Current template: @template[$templateIndex] ${templateIndex} , Current Input: ${in}, Current distance: ${distance_travelled}."
	} while ($in ne @template[$templateIndex]);


}
