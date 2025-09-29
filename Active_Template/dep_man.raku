use File::Stat < stat lstat >; # I had to `zef install File::Stat` to allow.

sub open_target_file ($input-file) {
    our $fh = open $input-file, :r;  # Open for reading

    if $fh {
        say "File opened successfully.";
    } else {
        say "Failed to open file.";
        die();
    }

    #say "modified: " ~ (now - $fh.IO.modified);
    say "modified: " ~ (
        DateTime.now + (
            DateTime.new(
                stat($input-file).mtime) -
                  DateTime.new(now)));

    #say "accessed: " ~ (now - $fh.IO.accessed);
    say "accessed: " ~ (
        DateTime.now + (
            DateTime.new(
                stat($input-file).atime) -
                  DateTime.new(now)));
    return $fh;
}    

sub MAIN($input-file) {
    my $fh = open_target_file("$input-file");
    my $html_content = "$input-file".IO.slurp();
    my $v_serial_html = S:g/'><'/">\n<"/ with $html_content;
    #m/^'<!-- Replace' \N+$/ ~~ $v_serial_html.split("\n").say;
    #for $v_serial_html.IO.lines() -> $line {
        #if ($line ~~ /'<"p>&lt;!&ndash;' \s+ Replace \s+ with \s+ \"( <-["]>+ )\" .* $/) {
            #if ($line == $line) { #~~ /'<"p>&lt;!&ndash;'/) {
            #my $file_to_insert = trim($0);
            #     my $nu_line = $line;
            #     say($file_to_insert);
            #     if so $file_to_insert.IO.s {
            #         "found it!".say;
                #my $insertion = $file_to_insert.IO.slurp;
                #my $svg2insert = $insertion ~~ /"<svg>" .* "</svg>"/;
                #$svg2insert = trim($svg2insert);
                #$nu_line = $nu_line.subst($nu_line, $insertion);
                #}
            
                #else{
                "didn't find it!".say;
                #}    
                #}     
                #}    
    #say $v_serial_html ~~ m/^'<!' \N+$/; 
    #say $v_serial_html;
     
}    

