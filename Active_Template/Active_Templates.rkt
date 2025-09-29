#lang scribble/manual

@(require scribble/text
  racket
  racket/format
  racket/date
  (for-label racket)
  scribble/core
  web-server/templates
  scribble/html-properties          
  scribble/latex-properties
  (only-in scribble/core style)
  (only-in scribble/html-properties attributes)
  (only-in html make-div)
 
)

@(define new-window-style
   (style #f (list (attributes '((target . "_blank"))))))

@(define currentDate (date->string (current-date) #t))
@(define version_string (string-join (list "0.1   (edition: " currentDate ")")))
  
@title["Active Templates for Plans, Reports and Contracts Using Raku/Perl6 Grammars" #:version @version_string]
@author{Marty Gipson}

@bold{BLUF}

I discuss the implementation of a formal grammar to automate the
quality assurance of specific formats, structure, terminology and key phrases
in a simply formatted document under test (DUT). The application of a grammar is
known as @italic{parsing}.

The DUT is a contract, test report, test plan or
other document, of which the format, structure, terminology and phrasing is
necessarily variable, yet must remain tightly controlled. 

"Simply formatted", means the DUT formats is not proprietary.
So, .pdf, .docx, .xl* files are not immediate candidates for parsing. Markdown, CSV, TSV,
JSON, XML, Racket-Scribble, and LaTeX are candidates, as long as the grammar
is written for the particular format. These simple formats are precursors to the
proprietary formats, so the distinction of "simply formatted" has to do with the
placement of the parsing operation in a workflow to arrive at the final
document.

The grammar is embedded into working computer code, possibly implementing
several grammars, and responses to their parses, The term I use for this is an
"active template". This would be applicable to each of the DUT types mentioned
in the second paragraph of this section, and to any templates for them.

The Raku programming language contains two constructs oriented these ends.
The simpler construct is the regular expression. The more complex one is known
as a grammar. To understand a grammar, we explain the concept of a
regular expression, how Raku has improved on this concept, and extended it
to the grammar.

I give examples, code included, of the simply formatted documents, to how to
implement each of the document types' active templates in a Raku grammer.

@;local-table-of-contents[#:style 'immediate-only]{}
@table-of-contents{}
@require[scriblib/footnote]


@section[#:tag "Regular Expressions"]{Regular Expressions}

@subsection[#:tag "Some Basics About Regular Expressions"]{Some Basics About Regular Expressions}

A @italic{regular expression} is a feature found in many programming languages.
Regular expressions are "regular", not in the meaning that they are ordinary, but
in that they @bold{regulate}. Regulation can take the form of ensuring a precise
character for character match (not very useful), or allow some variation between
key terms and phrases, and within an overall structure. This regulation
is done by comparing a string (or document) to the regular expression in an
operation known as @italic{parsing}. If parsing is a precise match, it evaluates
to True. Anything else evaluates to False. Execution of further code can respond
to either of these states.

You form a regular expression by the mixing of specific literal, and
generalized tokens. Each alphabetic character from American English is
a literal-match token. Beyond that, however, characters are, more often than
not, special, meaning something other than its traditionally accepted meaning.
particular non alphabetic characters or sequences that include them translate to
generalized meaning, such as "only at the beginning of a line", or "not before
a particular literal sequence of charcters".

There are also @italic{adverbs} which are a particular string before a colon.
These can declare a change of general assumptions, such as that 

For example, unless quoted or escaped, whitespace: a literal space,
tab, or line end, is @bold{not significant} in regular expressions. Punctuation marks
are significant, but likely @bold{do not} mean what they do in English text. 

@subsection[#:tag "\
An Example of Contract Language in a Regular Expression\
"]{An Example of Contract Language in a Regular Expression}

Here, from the @italic{@hyperlink[#:style new-window-style "\
https://usaf.dps.mil/:w:/r/teams/SpaceDelta1212/Shared%20Documents/6.2%20Standard%20Contract%20Language/Contract%20Language%20FAQs.docx?d=w3281e4f66e7547fd83cc620bc505ee13&csf=1&web=1&e=7Ppue8
"]{Contract Language FAQs}} in Space Delta 12's SharePoint @italic{@hyperlink[#:style new-window-style "\
https://usaf.dps.mil/:f:/r/teams/SpaceDelta1212/Shared%20Documents/6.2%20Standard%20Contract%20Language?csf=1&web=1&e=fxMlYk
"]{Documents/6.2 Standard Contract Language}} is an example of a contract language template phrase:

@smaller{
'The contractor shall grant noncommercial rights "[unlimited, government
purpose, restricted, limited, SNLR, SBIR (Program will choose one of the data
rights list in this bracket)] to all test related artifacts to
the government who can use, modify, reproduce, release, or disclose technical
data or computer software in whole or in part, in any manner, and for
government test purposes, and to have or authorize others to do so IAW
[DFARS 252.227]'}

Here, in the context of a Raku sandbox that provides a numbered prompt
, is the contract language phrase from above, converted into a
regular expression:

@verbatim{
[0] > my $contract_pattern_001 = (/'The contractor shall grant noncommercial ' 
 'rights ' [unlimited|government\s+purpose|restricted|limited|SNLR|SBIR] 
 ' to all test' <[\s_-]>+ 'related artifacts to the government who can use, ' 
 'modify, reproduce, release, or disclose technical data or computer software ' 
 'in whole or in part, in any manner, and for government test purposes, and to ' 
 'have or authorize others to do so IAW [DFARS 252.227]'/);
 }

Basically, you can just accept this statement at face value. However, if you
want or need to fully understand, several things to know about the conversion:
@itemlist[#:style 'compact
    @item{The Raku sandbox, also known as a read, evaluate, print loop, or
        just REPL, provides a numbered prompt: "@code{[0] >}"}
    @item{So to not to require retyping the phrase/regular expression, it's placed into a
        meaningfully named variable @code{$contract_pattern_001}. This variable
        is introduced as a "my" variable (allows co-existence with another
        variable of the same name), and is assigned by a single equals
        sign ("@code{=}"): @code{my $contract_pattern_001 = }}
    @item{The actual regular expression is contained between a pair of forward
        slashes ("@code{//}")}
    @item{In accordance with the fact that to be meaningful, regular expression
        whitespace must be quoted or escaped, note that the regular expression
        consists of a series of single-quoted phrases. Quoting does not affect 
        the literal matching of the alphabetic letters, and allows the 
        interposition of spaces.}
    @item{The list that, in the FAQ text, is square bracketed, double quoted, comma delimited,
        and accompanied by a note to the reader ... :
        @itemlist[#:style 'compact
            @item{"[unlimited, government purpose, restricted, limited, SNLR,
                SBIR (Program will choose one of the data rights list in this
                bracket)]"}]}
                         
    @item{... is converted to a sub-expression that @italic{alternates} on the
        different possibilities of what the user may enter:
        @itemlist[#:style 'compact
            @item{@verbatim{[unlimited|government\s+purpose|restricted@"|"limited@"|"SNLR@"|"SBIR]}}
            @item{We omit the note, because the regular expression automatically verifies what
                the note directed the user to do.}

            @item{We introduce a character class for whitespace @verbatim|{\s}|
                It has a quantifier, a plus sign that denotes at least one, and
                possibly any quantity of whitespace: @verbatim|{\s+}|}                           



                              ]}]


@verbatim{
[unlimited|government\s+purpose|restricted|limited|SNLR|SBIR]
}
This allows any single one of the terms, separated by vertical bars, to be in
the actual contract phrase.

Here is an example of actually running a candidate phrase past the regular
expression. The regular expression is now contained in the variable named
@code{$contract_pattern_001}.

@verbatim{
[1] > say so 'The contractor shall grant noncommercial rights unlimited to '
~ 'all test related artifacts to the government who can use, modify, '
~ 'reproduce, release, or disclose technical data or computer software in '
~ 'whole or in part, in any manner, and for government test purposes, and '
~ 'to have or authorize others to do so IAW [DFARS 252.227]'
~~ $contract_pattern_001;
True
}

@section[#:tag "Grammars"]{Grammars}

Grammars are an extension of the concept of a regular expression.

With a grammar, marshall numerous regular expressions to work on a
document. For grammars, the expressions are one of three types:

@itemlist[#:style 'compact
    @item{token}
    @item{regex}
    @item{rule}
]

Each of these type of expressions starts a pattern match but each has it's own
set of assumptions regarding:

@itemlist[#:style 'compact
    @item{whitespace}
    @item{backtracking}
    @item{usage/anchoring}
]

A @bold{@italic{token}} assumes @bold{@italic{no} backtracking},
whitespace @bold{@italic{in}significant}, and the expression is anchored to
begin and end matching per anchors given in the expression.

Because of no
backtracking (which adds time), tokens are fastest to arrive at the answer of
whether the expression fails to match. Tokens are often the most likely used
expressions in a grammar.

A @bold{@italic{regex}} assumes @bold{@italic{backtracking}},
whitespace @bold{@italic{significant}}, and the expression is anchored to
begin and end matching per anchors given in the expression.

Because of backtracking, regexes are the most versatile way to allow several
different ways of matching in one exprission.

A @bold{@italic{rule}} assumes @bold{@italic{backtracking}},
whitespace @bold{@italic{in}significant}, and the expression is anchored to
the current start point to the end, or, at top-level usage it assumes anchoring
at each end, meaning it tries to match the entire string.

All three types can be made to deviate from their initial assumptions via
the use of @bold{@italic{adverbs}} as described for regular expressions. 

@subsection[#:tag "
An Example of Contract Language in a Grammar
"]{An Example of Contract Language in a Grammar}

Here, from the Space Delta 12's SharePoint directory:
@italic{@hyperlink[#:style new-window-style "\
https://usaf.dps.mil/teams/SpaceDelta1212/Shared%20Documents/Forms/AllItems.aspx?csf=1&web=1&e=fxMlYk&CID=752984c8%2D1fed%2D4964%2Da261%2D1fd702ed4784&FolderCTID=0x01200068FB053FCE1CE64B8B3B2068214A9170&id=%2Fteams%2FSpaceDelta1212%2FShared%20Documents%2F6%2E2%20Standard%20Contract%20Language&viewid=3d842a8e%2Dcb3c%2D41fa%2Db24c%2Da67fa47c9539\
"]{Documents/6.2 Standard Contract Language}},
within that, from the PowerPoint slide deck named for the Standard Contract Language Working Groupz: @italic{@hyperlink[#:style new-window-style "\
https://usaf.dps.mil/:p:/r/teams/SpaceDelta1212/Shared%20Documents/6.2%20Standard%20Contract%20Language/SCLWG%20-%209%20Aug%2023%20SIF.pptx?d=wf4f45312f8504bd3ad22bfee5463c2e5&csf=1&web=1&e=emvxwh\
"]{SCLWG - 9 Aug 23 SIF.pptx}} are four examples of @italic{shall statements} in operational test & training infrastructure (OTTI) contract language phrasing, regarding:

@itemlist[
          

@item{network access:

@smaller{"The contractor shall grant government and associated support contractors access
to networks, test software, simulation tools, and engineering models utilized
in the test program upon contract initiation and throughout the system
lifecycle."}}

@item{planning:

@smaller{"The contractor shall assemble, integrate, and test software and hardware, prior
to installation."}}

@item{SMEs:

@smaller{"The contractor shall provide SME support to all Joint Reliability and
Maintainability Evaluation Team (JRMET) activities, as requested by the
government."}}

@item{data rights:

@smaller{'The contractor shall employ M&S capabilities for the development, test,
verification, and validation of the item under test and provide
"unlimited/government purpose" rights for all M&S capabilities developed
for this purpose.'}}
]


@subsection[#:tag "
An Example of Reports Language in a Grammar
"]{An Example of Reports Language in a Grammar}

I have a report that I share with my CTT chief, squadron DO, and
Commander. The report follows a cyclical format. The topmost cycle is monthly,
and contains subsections having to do with my civilian Acqdemo commitments.
There are also subsubsections which may or may not be in place in a given
month.

I made a toy version of this report to help me work up to the actual instance.
The toy is only two months long, has only two commitments, named with a term
that begins with "Qu". It is simplified in its depth too:

@verbatim|{
#lang scribble/manual

@title["\
Contribution Monthly Report\
" #:version "0.001"]

@table-of-contents{}

@section[#:tag "\
Report of 2024 12(December) 31\
"]{Report of 2024 12(December) 31}

@subsection{Contribution Factors Progress, 2024 12(December)}

@subsubsection[#:tag "\
Factor 1: Quaffing, 2024 12(December)\
"]{Factor 1: @italic{Quaffing}, 2024 12(December)}

Random lines of text.

@subsubsection[#:tag "\
Factor 2: Quenching, 2024 12(December)\
"]{Factor 2: @italic{Quenching}, 2024 12(December)}

Random lines of text.

@section[#:tag "\
Report of 2024 11(November) 30\
"]{Report of 2024 11(November) 30}

@subsection{Contribution Factors Progress, 2024 11(November)}

@subsubsection[#:tag "\
Factor 1: Quaffing, 2024 11(November)\
"]{Factor 1: @italic{Quaffing}, 2024 11(November)}

Lines of Text

@subsubsection[#:tag "\
Factor 2: Quenching, 2024 11(November)\
"]{Factor 2: @italic{Quenching}, 2024 11(November)}

Lines of text.

@index-section{}
}|

@;The output of the above code is <here>

What I'd like you to notice, in either the code above, is that
that each top level section is a month, and that within that section are sub
sections that each have their own repetitive name, with the year and month
both appended.

Here is a grammar suited to parse this report, no matter how long in months
the report gets:

@verbatim|{
use v6;

# Enable the grammar debugger
#use Grammar::Debugger;
use Grammar::Tracer;

# Hardcoded file name
my $file-name = 'short_obfu_Monthly_Notes.rkt';

# Slurp the file content
my $file-content = try $file-name.IO.slurp;
if $! {
    die "Error reading file '$file-name': $!";
}

grammar MonthlyReport {
    token TOP {
        :my $*tsymm;         # A dynamic variable for current time (year month)
        
        <lang-statement>   #\   
        <title>            #|
        <table-of-contents># >-named tokens defined further on in the grammar.
        <monthly-cycle>+   #|
        <index>            #/
        .*                   # Critical to parsing to end of document.
        
        #{say 'TOP ->' ~ $¢ ~ '<- TOP';}$ # Uncomment for diagnostic.
    }

    token lang-statement {
        ^^'#' lang \s+ scribble '/' manual \n
    }

    token title {
        \n
        '@title["\\' \n 
        'Contribution Monthly Report\\' \n
        '" #:version "' <[\d .]>+ '"]' \n
        
        #{say '->' ~ $¢ ~ '<-';}
    }

    token table-of-contents {
        \n
        '@table-of-contents{}' \s*? \n
    }

    token monthly-cycle {
        #{say $*tsymm}
        <section-wrt-month>
        <contribution-factors-progress>
    }

    token this-sections-yyyy-mm-Month {
        (\d\d\d\d \s \d\d \([
            |January
            |February
            |March
            |April
            |May
            |June
            |July
            |August
            |September
            |October
            |November
            |December
        ]\))
        {$*tsymm = $0;
        
        #say '->' ~  $*tsymm ~ '<-';
        }
    } 

    token section-wrt-month {
        \n
        '@section[#:tag "' \\ \n
        'Report of '
        <this-sections-yyyy-mm-Month> \s [29|30|31] \\ \n 
        '"]{Report of ' <this-sections-yyyy-mm-Month> \s \d\d \} \n 

        #{say '->' ~ $¢ ~ '<-';}
    }

    token contribution-factors-progress {
        \n
        '@subsection{Contribution Factors Progress, '
        <this-sections-yyyy-mm-Month> \} \n
        <factor1>
        <factor2>
        
        #{say '->' ~ $¢ ~ '<-';}
    }

    token factor1 {
        \n
        '@subsubsection[#:tag "\\' \n
        'Factor 1: Quaffing, ' <this-sections-yyyy-mm-Month> \\ \n
        '"]{Factor 1: @italic{Quaffing}, ' <this-sections-yyyy-mm-Month> \} \n
        .*? <?before \n\@subsubsection>
        
        #{say 'factor 1 ->' ~ $¢ ~ '<- factor 1';}
    }

    token factor2 {
        \n
        '@subsubsection[#:tag "\\' \n
        'Factor 2: Quenching, ' <this-sections-yyyy-mm-Month> \\ \n
        '"]{Factor 2: @italic{Quenching}, ' <this-sections-yyyy-mm-Month> \} \n   
        .*? <?before [\n\@section | \n'@index-section'] >
        
        #{say 'factor 2 ->' ~ $¢ ~ '<- factor 2';}
    }


    token index {
        \n
        '@index-section{}'
        
        {say 'index ->' ~ $¢ ~ '<- index';}
    }
}

# Check the format of the file content
my $M = MonthlyReport.parse($file-content); 

if $M {
    say "The file format is valid.";
} else {
    say "The file format is invalid.";
}
}|



 