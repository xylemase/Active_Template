# contract-to-token.raku

sub MAIN(Str:D $sentence, Str:D $name = 'clause') {
    my @fragments = tokenize-with-spacing($sentence);
    my $raku-token = generate-token(@fragments, $name);
    say $raku-token;
}

sub tokenize-with-spacing(Str $text --> List) {
    my @chunks;
    for $text.comb(/ \S+ | \s+ /) -> $piece {
        @chunks.push: $piece ~~ /\s+/ ?? '\s+' !! $piece;
    }
    return @chunks;
}

sub generate-token(@parts, Str $name --> Str) {
    my @body;

    for @parts -> $part {
        if $part eq '\s+' {
            @body.push: '\s+';
        } else {
            my @subs = $part.comb(/ \w+ | <-[\w\s]> /);
            for @subs -> $tok {
                @body.push: format-token($tok);
            }
        }
    }

    my $out = 'token ' ~ $name ~ '{' ~ "\n" ~ '    ^';
    my $line = '';

    for @body -> $t {
        my $add = " $t";

        if $line.chars + $add.chars > 76 {  # 76 = 80 - indent
            $out ~= "$line\n   ";
            $line = $add;
        } else {
            $line ~= $add;
        }
    }

    $out ~= "$line \$\n}";
    return $out;
}

sub format-token(Str $tok --> Str) {
    $tok ~~ /^ \w+ $/ ?? $tok !! "'" ~ $tok.subst(/\'/, "\\'", :g) ~ "'";
}
