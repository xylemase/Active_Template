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
 
    token SME {
        \n*
        <contractor-shall> support <.ws> the <.ws> Program <.ws> Office <.ws>
        Deficiency <.ws> Reports <.ws> \(DR\) <.ws> and <.ws> Joint <.ws>
        Deficiency <.ws> Reporting e<.ws> System <.ws> (JDRS) <.ws> process
        <.ws> consistent <.ws> with <.ws> the <.ws>
        <sme-entity>\.   
 
        #{say '「' ~ $¢ ~ '」';}
    }

    token E_1_A {
        \n*
        <contractor-shall> shall \s+ provide \s+ traceability \s+ of \s+ 
        performance \s+ and \s+ suitability \s+ measures \s+ <iaw> \s+
        <dids-cdrl-per-pmo> \s+ to \s+ satisfy \s+ the <sos-systems> \s+
        architecuture \s+ requirements \s+ found \s+ at 
    }    

    token sitp-plan {
        ^[System \s+ Integration \s+ and \s+ Test \s+ Plan ( \s+ \( )? ]?
        [SITP]? {} $($0 ?? ')' !! '') $
    }

    token sos-systems {
        ^[[S|s]ystem \s+ of \s+ [S|s]ystems ( \s+ \( )? ]?
        [S[O|o]Ss?]? {} $($0 ?? ')' !! '') $
    }

    token dids-cdrl-per-pmo {
        ^
        | <cdrl-reqs>
        | <did-data>
        $
        {
            say "Advice: Check in with the PMO regarding the choice of either "  
            & "Contract Data Requirements List(s) (CDRL(s)) or Data Item 
            Description(s) (DID(s)) at line {$*LINE}.";

        }       
    }

    token did_data {
        ^[[D|d]ata \s+ [I|i]tem \s+ [D|d]escriptions? ( \s+ \( )? ]?
        [DIDs?]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }

    token pmo_office {
        ^[[P|p]rogram \s+ [M|m]anagement \s+ [O|o]ffice ( \s+ \( )? ]?
        [PMO]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }

    token cdrl_reqs {
        ^[[C|c]ontract \s+ [D|d]ata \s+ [R|r]equirements [L|l]ists?
        ( \s+ \( )? ]?
        [CDRLs?]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }

    #token gfi_ref {
        #    ^ [ 

    token gfi_info {
        ^[[G|g]overnment \s+ [F|f]urnished \s+ [I|i]nfo[rmation]?
        ( \s+ \( )? ]?
        [GFI]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }
     
    token itt_team {
        ^[Integrated \s+ Test \s+ Team ( \s+ \( )? ]?
        [ITT]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }    

    token temp_plan {
        ^[Test \s+ <binom-and> \s+ Evaluation \s+ Master \s+ Plan( \s+ \( )? ]?
        [TEMP]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }    

    token dr-deficiency {
        ^ [[D|d]eficiency \s+ [R|r]eport( \s+ \( )? ]?
        [DR]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }

    token tes-strategy {
        ^[Test \s+ [and|&] \s+ Evaluation \s+ Strategy ( \s+ \( )? ]?
        [TES]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }    

    token tes-squadron {
        ^[Test \s+ [and|&] \s+ Evaluation \s+ Squadron ( \s+ \( )? ]?
        [TES]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }    

    token smes-experts {
        ^[[S|s]ubject \s+ [M|m]atter \s+ [E|e]xperts ( \s+ \( )? ]?
        [SMEs]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }    

    token ato-status {
        ^[[A|a]uthority \s+ to \s+ [O|o]perate ( \s+ \( )? ]?
        [ATO]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }    

    token zta-arch {
        ^[[Z|z]ero \s+ Trust \s+ [A|a]rchitecture ( \s+ \( )? ]?
        [ZTA]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    }    

    token rmf-framework {
        ^[Risk \s+ Management \s+ Framework ( \s+ \( )? ]?
        [RMF]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token itf-framework {
        ^[Integrated \s+ Test \s+ Framework ( \s+ \( )? ]?
        [ITF]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token mot-and-e {
        ^[Multi-[S|s]ervice \s+ Operational \s+ Test \s+ <binom-and> Evaluation
        ( \s+ \( )? ]?
        [MOT\&E]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 
 
    token dt-and-e {
        ^[Developmental \s+ Test \s+ <binom-and> \s+ Evaluation
        ( \s+ \( )? ]?
        [DT\&E]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 
 
    token it-and-e {
        ^[Integrated \s+ Test \s+ <binom-and> \s+ Evaluation
        ( \s+ \( )? ]?
        [IT\&E]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token ot-and-e {
        ^[operational \s+ Test \s+ <binom-and> \s+ Evaluation
        ( \s+ \( )? ]?
        [OT\&E]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token ot-and-e {
        ^[Operational \s+ Test \s+ <binom-and> \s+ Evaluation
        ( \s+ \( )? ]?
        [OT\&E]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token poa-action {
        ^[[P|p]lan \s+ of \s+ [A|a]ction
        ( \s+ \( )? ]?
        [POA]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token fte-employee {
        ^[[F|f]ull \s+ [T|t]ime \s+ [E|e]mployee
        ( \s+ \( )? ]?
        [FTE]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token fte-employee-pl {
        ^[[F|f]ull \s+ [T|t]ime \s+ [E|e]mployees
        ( \s+ \( )? ]?
        [FTEs]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token jitc {
        ^[Joint \s+ Interoperability \s+ Test \s+ Command
        ( \s+ \( )? ]?
        [JITC]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token sut-sys {
        ^[[S|s]ystem \s+ [U|u]nder \s+ [T|t]est
        ( \s+ \( )? ]?
        [SUT]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
    } 

    token fsw {
        ^[[F|f]light \s+ [S|s]oftware
        ( \s+ \( )? ]?
        [FSW]? {} $($0 ?? ')' !! '') <!{ ( '' == $/ ) }>  $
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
