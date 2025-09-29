#lang scribble/manual

@(require(for-label "./shared_job_doc_definitions.rkt"))

@;(require scribble/text)
@;(require racket)
@;@(require (for-label racket))
@;(require racket/date)
@;@(require scribble/core)
@;@(require calendar)
@;@(require web-server/templates)
@;@;(require github-api)
@;@(require scribble/html)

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


@; The next two blocks, and the use of the defined new-window-style come from: 
@; https://groups.google.com/forum/#!topic/racket-users/u-9n7x0o8SQ:
@;require(scribble/core)
@;require(scribble/html-properties)


@(define new-window-style
   (style #f (list (attributes '((target . "_blank"))))))


@(define currentDate (date->string (current-date) #t))
@(define version_string (string-join (list "0.1  (edition: " currentDate ")")))

@title["Preventing Billions in Waste: Standardizing Contract Language with Automated Grammar Checking\
" #:version @version_string]

@author{Marty Gipson} edition: Tuesday, July 14th, 2025 9:42am

@section{The Pitch}

In U.S. defense acquisition, a single misplaced word or vague phrase can result in:
  @itemlist[#:style 'compact
            @item{years of delay,}
            @item{billions in cost overruns,@linebreak{}
               or}
            @item{capabilities that never meet mission requirements.}
]
This is not speculation:

  @itemlist[#:style 'compact
            @item{The C-17 Globemaster III@linebreak{}
               and }
            @item{The Littoral Combat Ship (LCS)
]

}]
are among the most well-documented examples—suffered heavily from
imprecise, inconsistent contract language.
@itemlist[#:style 'ordered
          
@item{@bold{The C-17 Globemaster III — Ambiguity in Performance and Cost Clauses}

@bold{Summary:}
The C-17 cargo aircraft program, initiated in the 1980s, was plagued by massive
delays and cost overruns—much of which was attributed to ambiguous contract
language that failed to hold the contractor accountable for specific
performance and schedule milestones.
@linebreak{}
@linebreak{}
@bold{Key Issues:}

    The original contracts contained vague definitions of performance requirements, such as payload capacity and runway length.

    The Air Force and McDonnell Douglas (the contractor) disagreed on what "fully mission capable" meant under contract terms.

    Clauses related to testing obligations and milestone-based payments did not clearly specify quantitative thresholds, which allowed the contractor to argue that payment was still due even when subsystems underperformed.

    Congressional hearings in the early 1990s revealed that the DoD had little recourse because the contract language was not firm enough to enforce penalties.
@linebreak{}
@bold{Impact:}
@linebreak{}
    Cost overruns exceeded $20 billion.

    Years of delay before the aircraft entered full production.

    A Government Accountability Office (GAO) report specifically called out “poorly written, overly flexible contract terms” as a contributing factor.
@linebreak{}
@bold{Lesson:}
@linebreak{}
This case exemplifies why contract language must be standardized and subject to
automated validation: even minor ambiguities in mission-critical clauses can
lead to drastically different interpretations, with multi-billion-dollar
consequences.@linebreak{}@linebreak{}}

@item{@bold{The Littoral Combat Ship (LCS) — “Fixed Price” vs. “Cost-Plus” Confusion}

@linebreak{}
@bold{Summary:}
@linebreak{}
The U.S. Navy's Littoral Combat Ship program was launched with two separate
contractors (Lockheed Martin and General Dynamics) building competing designs.
Misunderstandings and poorly defined contract types resulted in spiraling costs
and contractual disputes.

@linebreak{}
@bold{Key Issues:}
@linebreak{}
    The Navy initially issued contracts that were intended to be “fixed price”, but were later revealed to include language characteristic of cost-plus contracts.

    This led to confusion over who was responsible for cost overruns: the Navy believed the contractor bore the risk, while the contractors claimed entitlement to reimbursement.

    Several contract modifications used language like “price adjustment as necessary,” without defining what conditions triggered adjustments or how they should be calculated.

    Misuse or vague use of terms like "long-lead items," "critical path," and "fully functional" created inconsistent expectations.

@linebreak{}
@bold{Impact:}
@linebreak{}
    Total program costs ballooned by more than $1 billion over initial estimates.

    Congress criticized the Navy for not holding contractors accountable.

    Eventually, the program was scaled back, and several ships were retired early due to reliability issues.

@linebreak{}
@bold{Lesson:}
@linebreak{}
This case demonstrates that even the classification of contract type—a
foundational acquisition decision—can be undermined by loose or conflicting
language. A contract grammar checking tool could validate that language
surrounding pricing models, deliverables, and risk allocation conforms to
well-defined standard.}
]

In both cases, clauses intended to
clarify performance expectations and cost obligations were too ambiguous to
enforce. The result:

@itemlist[#:style 'compact
     @item{multibillion-dollar setbacks,}
     @item{adversarial contractor
relationships,@linebreak{} and }
     @item{weakened warfighter readiness.}

]

These are not isolated incidents. The Government Accountability Office (GAO)
has repeatedly identified poorly written contracts as a systemic risk in
defense procurement:

@itemlist[
          @item{@bold{High‐Risk Designation for Defense Acquisitions & Contract Management (GAO‐07‐1098T, 2007):}
In testimony highlighting systemic challenges across federal procurement, GAO
placed DOD weapon system acquisition and contract management on its “High‐Risk
List”, noting that poor contract requirements, inappropriate contract types, and
weak oversight continued to hamper performance‐based outcomes.}

@item{@bold{Persistent Risk Over Nearly Two Decades:}
The GAO report emphasized that since the late 1990s, DOD weapon acquisition
programs have "continued to take longer to develop, cost more, and deliver fewer
quantities and capabilities than planned." The root causes include vague
requirements, ill‐suited contract incentives, and ineffective contract
oversight, directly implicating flawed language and structure as major risk
factors.}]
@linebreak{}
@linebreak{}

@section{What if we had a safeguard?}

@linebreak{}
@linebreak{}

A Standard Contract Language Checking Tool, powered by Raku grammars, enables
us to go beyond spellcheckers and style guides. It enforces structural and
semantic correctness across contract clauses—ensuring that every contract
adheres to vetted patterns of language.}
]

This tool can:
    @itemlist[#:style 'compact
    @item{Detect undefined or ambiguous terminology,}

    @item{Flag improper use of clause structures (e.g., mixing fixed-price and cost-plus language),}

    @item{Enforce policy-aligned phrasing for performance metrics, acceptance criteria, and risk-sharing models,}

    @item{Provide maintainable, testable grammars that evolve with FAR/DFARS changes.}
    ]

Just as compilers enforce correctness in source code, contract grammars enforce correctness in legal code.

If we wouldn’t deploy software without compiling it, why would we deploy contracts without parsing them?
2. Sample Problematic Clause + Fixed Clause via Grammar Enforcement
Scenario: Confusion over pricing type
✖ Original (Problematic) Clause:

    The Contractor shall be reimbursed for all allowable costs incurred during production, subject to price adjustment if production delays occur.

Problem:

    Combines cost-reimbursement ("shall be reimbursed for all allowable costs") with price adjustment language often found in fixed-price contexts.

    No definition of what constitutes a delay or what triggers the price adjustment.

    Ambiguity in contract type classification.

✔ Revised (Grammar-Conforming) Clause:

    This is a Firm-Fixed-Price (FFP) contract. The Contractor shall deliver the specified items for the fixed price stated herein. No price adjustments shall be made for production delays unless excusable under FAR 52.249-14, “Excusable Delays.”

Features of the corrected clause:

    Explicitly identifies contract type.

    Cross-references the applicable FAR clause to define "excusable delays."

    Eliminates reimbursement ambiguity.

Example of Raku Grammar Rule for Price Clause Validation:

@verbatim{
token price-clause {
    <contract-type> \. \s*
    'The Contractor shall' \s+ <price-term> \s+
    'for the fixed price' \s+ ['stated'|'set forth'] \s+ 'herein' \.?
}

token contract-type {
    'This is a' \s+ <ffp | cpff | cpif | t&m> \s+ 'contract'
}

proto token price-term {*} 
token price-term:ffp { 'deliver the specified items' }
token price-term:cpff { 'be reimbursed for all allowable costs' }
}
# Add FAR reference matching...

This grammar ensures:

    Contract type is declared explicitly.

    Price behavior conforms to the type.

    Forbidden or mismatched phrasings (e.g., CPFF language inside FFP clauses) are caught early.

Would you like this refined into a visual aid (e.g., diagram or animation showing the mismatch detection), or expanded into a short white paper or presentation script?
You said:
An animation please, ideally as an SVG, so I can embed it into an HTML doc.


