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

@(define LightGreyMeansCodeLiteral
   (make-style "TextHighlightLightGrey"
       (list (make-css-addition "special_meaning_text_highlights.css")
             (make-css-addition "dot.css")
           (make-tex-addition "inbox.tex"))))

@(define GreenMeansGetAfterThis
   (make-style "TextHighlightBrightGreen"
       (list (make-css-addition "special_meaning_text_highlights.css")                     
           )))

@(define (get-after str)
    @elem[#:style GreenMeansGetAfterThis]{@str})

@(define (code-literal str)
    @elem[#:style LightGreyMeansCodeLiteral]{@racketfont{@str}})

@(define currentDate (date->string (current-date) #t))
@(define version_string (string-join (list "0.1 (edition: " currentDate ")")))



  
@title[#:tag "top" #:version @version_string]{System Requirements}

@elemtag["my email address"]{}
@author{Marty Gipson <donald.gipson@"@"spaceforce.mil>}

@bold{Executive Summary:}@linebreak{}@linebreak{}
Requirements documentation:

@verbatim{
UNCLASS

I need some notional data to try out an idea I have for a NLP system to translate between standard contract language and requirements for acquisition.

Let’s say we are trying to field a DeathStar, like in StarWars. Can you provide a set of notional requirements? I intend to try to process these into contract language. In my mind this means adding deontic force to some modal helpers, like “system should ...” to “Contractor shall”. I don’t want you to provide that translation, but I want an assortment of requirements that I can begin to provide such a translation too. Bonus points for some diversity in the requirements: their phrasing, format and so on.

Created by you September 16, 2025 using Gemini 2.0 Flash

Okay, here is a set of notional requirements for the Death Star project, aiming for diversity in phrasing and format to give your NLP system a good workout. They are loosely based on real acquisition requirements, but simplified and, obviously, somewhat fantastical.

Death Star Acquisition Requirements Document (Draft)

1.0 Introduction

This document outlines the requirements for the design, development, construction, testing, and deployment of a fully operational mobile space station with planetary destruction capabilities, designated “Death Star.”

2.0 System Requirements

    1 Core Functionality
        The Death Star system must possess the capability to destroy planetary bodies with a single directed energy weapon discharge.
        A successful planetary destruction shall result in the target planet being reduced to an asteroid field.
    2 Mobility & Positioning
        The station should be capable of hyperspace travel with a minimum range of 10 light years between jumps.
        Precise station positioning is required , enabling accurate targeting of designated planetary targets. Positional accuracy will be within +/- 1 km at a distance of 1 light second.
    3 Shielding & Defense
        The battle station must be equipped with defensive shielding capable of withstanding sustained fire from at least 100 capital ships for a duration of one standard hour.
        A minimum of 7,400 TIE fighters are to be deployed for defense against starfighter attacks.
        Point defense systems are also a requirement. These point defense systems must be able to engage targets within a 50km radius.
    4 Power Generation
        The power core should generate sufficient energy to support continuous shield operation, life support, weapons systems, and other onboard systems.
        The power core's operation cycle is required to be a minimum of 10 years.
    5 Life Support
        The Death Star needs to support a crew of at least 1,000,000 personnel.
        Internal atmosphere must be breathable for humans and compatible alien species (list provided in Appendix A).
        Waste recycling and water reclamation systems are also required .
    6 Security
        Internal security must prevent unauthorized access to critical systems (e.g., weapons control, navigation).
        The station will incorporate detention facilities for prisoners of war.
        An independent control system should be designed to oversee all access pathways to the main reactor core.
    7 Weapon Systems
        The primary weapon is a planet-destroying superlaser.
        Secondary weapon systems shall include turbolasers and ion cannons.
        Targeting systems must achieve a hit probability of 99.9% on planetary targets.
    8 Construction & Materials
        Construction shall utilize readily available (where "readily available" is defined by appendix B) resources, minimizing reliance on rare or exotic materials where feasible.
        The structure must withstand impacts from large asteroids (up to 100 meters in diameter).

3.0 Testing & Verification

     
        The integrated system shall undergo rigorous testing and verification to ensure compliance with all requirements.
        Subsystem testing will be performed prior to integration.
        The primary weapon system must be tested on a uninhabited planetary body prior to operational deployment.

4.0 Documentation

     
        Detailed technical documentation is required for all aspects of the system, including design specifications, operational procedures, and maintenance schedules.
        All documentation will adhere to the Galactic Standard Documentation Format (GSDF).
        Documentation needs to be provided in both hard copy and digital formats.

5.0 Schedule

     
        The Death Star project should be completed within 20 standard years from contract award.
        Key milestones are :
            Preliminary Design Review (PDR): 2 years
            Critical Design Review (CDR): 5 years
            First Article Testing (FAT): 15 years
            Operational Deployment: 20 years
            The Contractor shall provide monthly status reports on project developments

6.0 Risk Management

     
        The Contractor shall identify and mitigate potential risks throughout the project lifecycle.
        A risk mitigation plan is required to be submitted with the proposal.
        Contractor should take all necessary steps to ensure that the project does not collapse due to a single vulnerability

7.0 Specific Performance Considerations

     
        The completed platform needs to appear sufficiently intimidating to discourage rebellion.
        The platform is required to be able to withstand the impact of a small fighter craft striking its surface.

Appendix A: Compatible Alien Species (Partial List)

    Humans
    Wookiees
    Ewoks
    Mon Calamari

Appendix B: Definition of "Readily Available Resources"

Readily available resources are those commonly found on planets within the Outer Rim territories and/or procurable through established trade routes within the Galactic Empire.

Notes for your NLP system:

    Variety of Phrasing: Notice the use of "must," "shall," "should," "is required," "needs to," "will be," "are to be," "also a requirement," etc.
    Implicit Requirements: Some requirements are implied rather than explicitly stated (e.g., "life support" implies a need for food production/storage).
    Different Levels of Specificity: Some requirements are very specific (e.g., +/- 1 km positional accuracy), while others are more general (e.g., "internal security").
    Embedded Lists: The schedule section includes a list of milestones.
    Definitions: Appendix B provides a definition for a term used in the requirements.
    Subject Matter Knowledge: Success with this project would ideally require a basic understanding of Star Wars lore. Your system might need to access external knowledge sources (e.g., a Star Wars wiki).
    Imperative vs. Descriptive Language: Requirements often use imperative language (commands/directives). Distinguishing this from descriptive text is important.

This set of requirements should provide a good starting point for your NLP experiment. Good luck! Let me know if you need more specific examples or variations.
}

Working files are in @code{C:\Users\marty\Projects\Active_Template\Requirements-Contract_Language} on my lab-box.