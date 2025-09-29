use v6;
 
# Enable the grammar debugger
#use Grammar::Debugger;
use Grammar::Tracer;

grammar DeathReq {
    has Int $!expected = 1;              # next section number we expect

    method !check-and-bump(Int $n) {
        $n == $!expected and ++$!expected and True
    }

    token ws          { [ \h* \n ]* }    # loose whitespace helper
    token int         { \d+ }            # simple integer

    # Number that must increment: 1,2,3,...
    token incnum      { <n=int> <?{ self!check-and-bump($<n>.Int) }> }

    token title       { <-[\n]>+ }
    rule  sentence    { \h* <-[.!?]>+ <[.!?]> }  # naive sentence
    rule  paragraph   { \n+ \h* <sentence>+ % \n+ }
    rule  section     {
        ^ \h* <incnum> \h+ <title> \n+ <paragraph>+  # header + one or more paragraphs
    }

    rule TOP          { <ws> <section>+ % <ws> <ws> $ }
}

sub MAIN($file-name) {
 
    # Slurp the file content
    my $file-content = try $file-name.IO.slurp;
    if $! {
        die "Error reading file '$file-name': $!";
    }
    
     
    # Check the format of the file content
    my $M = DeathReq.parse($file-content);
     
    if $M {
        say "The contract language is valid.";
    } else {
        say "The contract language is invalid.";
    }
}
