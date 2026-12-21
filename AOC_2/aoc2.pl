#Run using 'perl' in command line
use strict;
use warnings;

use Path::Tiny; # Filepath utility.
use autodie;    # some sort of error handling close.
use feature 'try';

my $directory = path("/home/nathan/Projects/AOC2026-nathub-repo/AOC_2");
my $file = $directory->child("example1.txt");

# The template we iterate through "roygbvroygbvroygbv..."
my @template = split(//,'roygbv');
my $templateLength = length($template);
my $templateIndex = 0;

my $fileContents = $file->slurp_utf8();

#Input text
my @input = split(//, $fileContents);
my $inputLength = length(@input);
my $inputIndex = 0;

foreach my $in (@input) {
	#for each character in my input text

	#for each input character, we will loop the template per character and count
	#we must remember to start on r, but not check r. 
	#If r is the first input character, we should loop 5 more times to reach r before continuing
	
}
