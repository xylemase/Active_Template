sub MAIN($orig_html_file) {
# This script is to insert SVG files into the HTML output from
# DrRacket. The HTML file is named on the command line invocation of this
# script. The files to be inserted are named in the .rkt source, on the 
# line where they are
# meant to begin, formatted as a full path inside of HTML multiline-style
# comment. 
    my $f = $orig_html_file;
    my $of = "{$orig_html_file}.out.html";
    
    say "The input file candidate is " ~ $f.IO.absolute ~"\n";

    my $fh = $f.IO.open;
    if $fh {
        say "Input file opened successfully.";
    } else {
        say "Failed to open input file.";
        die();
    }

    my $ofh = $of.IO.open: :a; 
    if $ofh {
        say "Output file opened successfully.";
    } else {
        say "Failed to open output file.";
        die();
    }


    my $insertion-mark = m:global/'<"p>&lt;!&ndash;' \s+ Replace \s+ with \s+ \"( <-["]>+ )\" .* $/;
    for $fh.IO.lines() -> $line {
        #say $line;
        #for $fh.IO.lines(:enc<utf8>) -> $line {
        my $nu_line = $line;
        if ($nu_line ~~ $insertion-mark) {
            repl();

            #say "found something";
            #our $file_2_insert = trim($0);
            #$file_2_insert = $0;  #trim($0);
            if ($file_2_insert ~~ $insertion-mark) { #.IO.s {
                "found it!".say;
                repl();
                my $insertion = $file_2_insert.IO.slurp;
                my $svg2insert = $insertion ~~ /"<svg" .* "</svg>"/;
                $svg2insert = trim($svg2insert);
                $nu_line = $nu_line.subst($insertion-mark, $insertion);
                #$ofh.IO.spurt($nu_line);
                $nu_line.say;
            }
            else {
                "I didn't find the .svg or .html file to be imported".say;  
            } 
            #$nu_line.say;   
        }else{
            #$line.say;
            $ofh.IO.spurt($line);
        }    
        
    }    
    $ofh.close();
}
