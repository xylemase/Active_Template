use v6;
 
# Enable the grammar debugger
#use Grammar::Debugger;
use Grammar::Tracer;

my $*req-enumn = 1;
 
grammar Requirements {
    token TOP {
        ^
        <requirements-element>+
        .*
        $
    }    

    # the following token is guided by the fact that these are all top level
    # divisions. At this point, we are proceeding from the top down, and merely
    # placing a reference to subordinate tokens.  
    token requirements-element {
        <intro>
        <system-requirements>
        <testing-and-verification>
        <documentation>
        <schedule>
        <risk-management>
        <specific-performance>
        <compatible-life-forms>
        <definitions>
    }

    # The following token contains a mix of literal matching, matching
    # sequences, and two references, `<fielding>` and `<project-descriptor>`.
    # The references must have token definitions.
    token intro {
        \n*
        1\.0\sIntroduction
        \n
        This \s+ document \s+ outlines \s+ the \s+ requirements \s+ for \s+ the
        \s+ <fielding> \s+ of \s+ a \s+ fully \s+ operational \s+
        <project-descriptor>.
    }    

    # The token definition for `<fielding>`.
    token fielding {
        design\, \s+ development\, \s+ construction\, \s+ testing\, \s+ and \s+
        deployment   
    }

    # The token definition for `<project-descriptor>`.
    token project-descriptor {
        fully \s+ operational \s+ mobile \s+ space \s+ station \s+ with \s+
        planetary \s+ destruction \s+ capabilities\, \s+ designated \s+
        \"Death Star\.\"
    }

    token system-requirements {
        <requirements-section-hdr>
        <requirements>
    }

    token requirements-section-hdr {
        \d+\(.\d+)? \s System \s+ Requirements
    } 

    # Requirements here are entirely decomposed into the individual
    # requirements. We ask for them in the order given here. 
    token requirements {
        <core-functionality>
        <mobility-and-positioning>
        <shielding-and-defense>
        <power-generation>
        <life-support>
        <security>
        <weapon-systems>
        <construction-and-materials>
    }    

    token core-functionality {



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
 
        #{say '「' ~ $¢ ~ '」';}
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
