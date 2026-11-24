# Lets every document find the shared files in assets/. Overleaf reads this file from the project root.
use Cwd;
my $assets = getcwd() . '/assets';
$ENV{'TEXINPUTS'} = "$assets:" . ($ENV{'TEXINPUTS'} // '');
$ENV{'BIBINPUTS'} = "$assets:" . ($ENV{'BIBINPUTS'} // '');
