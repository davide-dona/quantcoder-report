# Lets every document find the shared files in assets/, and keeps build files in a build/ folder next to it.
# Overleaf reads this file from the project root and sets its own output folder.
use Cwd;
# latexmk may start in a document's folder, so walk up to the folder holding this file
my $root = getcwd();
$root =~ s{/[^/]*$}{} until $root eq '' or -e "$root/latexmkrc";
$ENV{'TEXINPUTS'} = "$root/assets:" . ($ENV{'TEXINPUTS'} // '');
$ENV{'BIBINPUTS'} = "$root/assets:" . ($ENV{'BIBINPUTS'} // '');
$out_dir = 'build';
