# Lets every document find assets/references.bib. Overleaf reads this file from the project root.
use Cwd;
$ENV{'BIBINPUTS'} = getcwd() . '/assets:' . ($ENV{'BIBINPUTS'} // '');
