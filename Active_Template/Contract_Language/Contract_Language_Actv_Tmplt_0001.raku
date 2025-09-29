use v6;
 
# Enable the grammar debugger
#use Grammar::Debugger;
use Grammar::Tracer;
 
grammar OTTI {
    token TOP {
        ^
        <contractual-element>+
        .*
        $
    }    
 
    token contractual-element {
        | <network-access>
        | <planning>
        | <sme-support>
        | <data-rights>
       
    }


    token network-access {
        \n*
        <contractor-shall> grant \s+ government \s+ and \s+ associated
        \s+ support \s+ contractors \s+ access \s+ to \s+ networks ',' \s+ test
        \s+ software ',' \s+ simulation \s+ tools ',' \s+ and \s+
        engineering \s+ models \s+ utilized \s+ in \s+ the \s+ test \s+ program
        \s+ upon \s+ contract \s+ initiation \s+ and \s+ throughout \s+ the
        \s+ system \s+ lifecycle \.

        {say '「' ~ $¢ ~ '」';}
        {say '「' ~ $¢.pos ~ '」';}
        {say '「' ~ $¢.orig ~ '」';}
        {say '「' ~ $¢.from ~ '」';}
        {say '「' ~ $¢.to ~ '」';}

    }
 
    token planning {
        \n*
        <contractor-shall> assemble \, \s+ integrate \, \s+ and \s+ test
        \s+ software \s+ <binom-and> \s+ hardware \, \s+ prior \s+ to \s+ 
        installation \.   
 
        #{say '「' ~ $¢ ~ '」';}
    }
 

    token sme-support {
        \n*
        <contractor-shall> provide \s+ :i SME :!i \s+ support \s+ to\s+ all \s+
        Joint \s+ Reliability \s+ and \s+ Maintainability \s+ Evaluation \s+
        Team \s+ \(JRMET\) \s+ activities \, \s+ as \s+ requested \s+ by \s+
        the \s+ government \.
 
        #{say '「' ~ $¢ ~ '」';}:
    }

    token data-rights {
        \n*
        <contractor-shall> employ \s+ <m-and-s> \s+ capabilities \s+ for \s+
        the \s+ development \, \s+ test \, \s+ verification \, \s+ <binom-and>
        \s+ validation \s+ of \s+ the \s+ item \s+ under \s+ test \s+ and \s+
        provide \s+ [unlimited|government] \s+ purpose \s+ rights \s+ for \s+
        all \s+ <m-and-s> \s+ capabilities \s+ developed \s+ for \s+ this
        \s+ purpose \.

        #{say '「' ~ $¢ ~ '」';}
    }

    token contractor-shall {
        The \s+ contractor \s+ shall \s+
    }    

    token binom-and {
        |and
        |'&' 
    }

    token m-and-s {
        :i M[od[eling]?]? \s* ['&'|and] \s* S[im[ulation]?]? :!i [\s '(M&S)']?
    }

    token MS {
        [m[od[eling]?]?\s?'&'\s?s[im[ulation]?]?]
    }    
 
}

sub MAIN($file-name) {
 
    # Slurp the file content
    my $file-content = try $file-name.IO.slurp;
    if $! {
        die "Error reading file '$file-name': $!";
    }
    
     
    # Check the format of the file content
    my $M = OTTI.parse($file-content);
     
    if $M {
        say "The contract language is valid.";
    } else {
        say "The contract language is invalid.";
    }
}
