# contract-to-token.raku

sub MAIN(Str:D $sentence, Str:D $name = 'clause') {
    #repl;
    my @fragments = tokenize-with-spacing($sentence);
    my $token = generate-token(@fragments, $name);
    say $token;
}

sub tokenize-with-spacing(Str $text --> List) {
    my @chunks;
    for $text.comb(/ \S+ | \s+ /) -> $piece {
        @chunks.push: $piece ~~ /\s+/ ?? '\s+' !! $piece;
    }
    return @chunks;
}

sub generate-token(@parts, Str $name --> Str) {
    my $out = 'token ' ~ $name ~ '{ ^';
    for @parts -> $part {
        if $part eq '\s+' {
            $out ~= ' \s+';
        } else {
            my @subs = $part.comb(/ \w+ | <-[\w\s]> /);
            for @subs -> $tok {
                $out ~= ' ' ~ format-token($tok);
            }
        }
    }

    $out ~= ' $ }';
    return $out;
}

sub format-token(Str $tok --> Str) {
    $tok ~~ /^ \w+ $/ ?? $tok !! "'" ~ $tok.subst(/\'/, "\\'", :g) ~ "'";
}
