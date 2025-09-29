token clause_exec_01{
    ^ The \s+ Contractor \s+ shall \s+ provide \s+ traceability \s+ of \s+
    performance \s+ and \s+ suitability \s+ measures \s+ IAW \s+ '[' CDRL '(' s
    ')' ',' \s+ DID '(' s ')' \s+ per \s+ PMO \s+ preference ']' \s+ to \s+
    satisfy \s+ the \s+ System \s+ of \s+ Systems \s+ architecture \s+
    requirements \s+ found \s+ at \s+ '[' GFI \s+ Reference ',' \s+ Government
    \s+ Reference \s+ Architecture \s+ Model \s+ file ',' \s+ Requirements \s+
    document ']' '.' $
}
token clause_data_01 {
    ^ The \s+ Contractor \s+ shall \s+ define \s+ and \s+ implement \s+ a \s+
    comprehensive \s+ schema ',' \s+ adhering \s+ to \s+ DoD \s+ metadata \s+
    guidelines \s+ as \s+ outlined \s+ in \s+ the \s+ DoD \s+ Chief \s+ Data
    \s+ Officer '\'' s \s+ memorandum \s+ on \s+ Federated \s+ Data \s+ Catalog
    \s+ Minimum \s+ Metadata \s+ Requirements ',' \s+ ensuring \s+ data \s+
    consistency \s+ and \s+ discoverability '.' \s+ Additionally ',' \s+ the
    \s+ Contractor \s+ shall \s+ use \s+ Government \s+ defined \s+ data \s+
    standards '/' formats \s+ and \s+ provide \s+ a \s+ description \s+ of \s+
    any \s+ non \s+ standard \s+ data \s+ formats ',' \s+ units \s+ of \s+
    measure ',' \s+ and \s+ data \s+ element \s+ sources \s+ for \s+ the \s+
    system \s+ generated \s+ data '.' $
}

token clause_data_03{
    ^ The \s+ Contractor \s+ shall \s+ provide \s+ <flex-smes> \s+ to \s+
    deliver \s+ initial \s+ training \s+
    to \s+ Government \s+ personnel \s+ on \s+ data \s+ collection ',' \s+
    retrieval ',' \s+ Extract ',' \s+ Transform ',' \s+ Load \s+ '(' ETL ')'
    \s+ processes ',' \s+ and \s+ other \s+ related \s+ data \s+ management \s+
    tasks \s+ as \s+ specified \s+ in \s+ '[' Refer \s+ to \s+ specific \s+
    document \s+ or \s+ section ',' \s+ e '.' g '.' ',' \s+ Appendix \s+ A ','
    \s+ Statement \s+ of \s+ Work ']' '.' \s+ This \s+ training \s+ shall \s+
    encompass \s+ both \s+ theoretical \s+ instruction \s+ and \s+ hands '-' on
    \s+ practical \s+ exercises \s+ designed \s+ to \s+ enable \s+ Government
    \s+ personnel \s+ to \s+ independently \s+ perform \s+ these \s+ functions
    '.' \s+ The \s+ Contractor \s+ shall \s+ ensure \s+ the \s+ provided \s+
    SMEs \s+ possess \s+ demonstrable \s+ expertise \s+ and \s+ experience \s+
    in \s+ the \s+ relevant \s+ areas ',' \s+ including \s+ data \s+ management
    \s+ best \s+ practices ',' \s+ '[' Specific \s+ data \s+ platforms '/'
    tools \s+ used ',' \s+ e '.' g '.' ',' \s+ specific \s+ database \s+
    software ',' \s+ ETL \s+ tools ']' ',' \s+ and \s+ relevant \s+ data \s+
    governance \s+ policies '.' \s+ Documentation \s+ of \s+ SME \s+
    qualifications ',' \s+ including \s+ resumes \s+ and \s+ relevant \s+
    certifications ',' \s+ shall \s+ be \s+ submitted \s+ to \s+ the \s+
    Government \s+ for \s+ approval \s+ prior \s+ to \s+ the \s+ commencement
    \s+ of \s+ training '.' \s+ Furthermore ',' \s+ the \s+ Contractor \s+
    shall \s+ provide \s+ at \s+ least \s+ one \s+ SME \s+ with \s+
    demonstrated \s+ high \s+ proficiency \s+ in \s+ physics '-' based \s+
    model \s+ development ',' \s+ specifically \s+ to \s+ support \s+ training
    \s+ related \s+ to \s+ the \s+ digital \s+ test \s+ components \s+ of \s+
    the \s+ system '.' \s+ This \s+ SME \s+ shall \s+ possess \s+ expertise \s+
    in \s+ '[' Specific \s+ modeling \s+ techniques ',' \s+ e '.' g '.' ',' \s+
    finite \s+ element \s+ analysis ',' \s+ computational \s+ fluid \s+
    dynamics ']' \s+ and \s+ their \s+ application \s+ to \s+ '[' Specific \s+
    system \s+ or \s+ domain ',' \s+ e '.' g '.' ',' \s+ aerospace \s+ systems
    ',' \s+ weather \s+ prediction ']' '.' \s+ This \s+ SME \s+ shall \s+ be
    \s+ responsible \s+ for \s+ delivering \s+ specialized \s+ training \s+ on
    \s+ the \s+ development ',' \s+ validation ',' \s+ and \s+ application \s+
    of \s+ physics '-' based \s+ models \s+ within \s+ the \s+ context \s+ of
    \s+ the \s+ system '\'' s \s+ digital \s+ testing \s+ environment '.' \s+
    The \s+ Government \s+ reserves \s+ the \s+ right \s+ to \s+ interview \s+
    and \s+ approve \s+ this \s+ specific \s+ SME \s+ prior \s+ to \s+ the \s+
    commencement \s+ of \s+ training \s+ activities '.' $
}

token flex-smes { ([s|S]ubject \s+ [m|M]atter \s+ [e|E]xperts) }
