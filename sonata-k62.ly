%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in A major"
  opus = "K.62"
  source = "https://s9.imslp.org/files/imglnks/usimg/e/ea/IMSLP626850-PMLP333766-Sonata_K._62_(as_L._45).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (2.5 . 0) (2.5 . -5)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1.5)) \etc
slurShapeC = \shape #'((0 . -1) (0 . 1) (0 . 0) (0 . -7)) \etc
slurShapeD = \shape #'((0 . -0.25) (0 . -0.25) (0 . -0.25) (0 . -0.25)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . -1.5)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . 1) (0 . 0)) \etc
slurShapeG = \shape #'((0.25 . 0) (0 . -0.2) (0.5 . -0.4) (0.5 . -0.4)) \etc

tieShapeA = \shape #'((0.25 . 0) (0 . 0) (0 . -0.5) (0 . 0)) \etc
tieShapeB = \shape #'((0.25 . -0.25) (0 . 0) (0 . 0) (0 . 0.25)) \etc

beamPositionsA = \once \override Beam.positions = #'(2 . -2)

moveAccidentalA = \once \override Accidental.extra-offset = #'(0.8 . 0)
moveAccidentalB = \once \override Accidental.extra-offset = #'(0.8 . 0)

%
% Music
%

global = {
  \time 3/8
  \key a \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    a''16-\slurShapeB ( gs a e cs a |
    \stemDown e'16 ds e b gs e) |
    \stemNeutral \tag layout { cs'4.\prallprall } \tag midi { cs4.\prall } |
    \tag layout { b4.\prallprall } \tag midi { b4.\prall } |
    cs16( e a, cs e, a |
    cs16 e a, cs e, a |
    cs16 e a, cs e, a |
    cs16 e a, cs e, a) |
    
    \barNumberCheck 9
    R4. |
    <gs b d f>8(\arpeggio e' d |
    \tag layout { c8-\insideSlur \prallprall } \tag midi { c\prall } b a) |
    <gs b d f>8(\arpeggio e' d |
    \tag layout { c8-\insideSlur \prallprall } \tag midi { c\prall } b) c(~ |
    c8 a') c,-\slurShapeF \( |
    \grace { d16( } c8)\trill b\) gs'(~ |
    gs8 a) c,-\slurShapeF \( |
    
    \barNumberCheck 17
    \grace { d16( } c8)\trill b\) fs'(~ |
    fs8 g) bf,\( |
    \grace { c16( } bf8) a\)\trill fs'(~ |
    fs8 g) bf,\( |
    \grace { c16( } bf8) a\)\trill e'(~ |
    e8 f) a,_\( |
    \grace { b16( } a8)\trill gs!\) a\( |
    \grace { b16( } a8)\trill gs\) a |
    
    \barNumberCheck 25
    \appoggiatura { a8 } b4 e8-. |
    \grace { g,32( } f8)(\trill e) d'-. |
    \grace { g,32( } f8)(\trill e) cs'!-. |
    \grace { g32( } f8)(\trill e) b'-. |
    \grace { g32( } f8)(\trill e) e'-. |
    \grace { b32( } a8)(\trill gs!) a-. |
    \appoggiatura { a8 } b4. |
    <a c>8( <g b>) <a c> |
    
    \barNumberCheck 33
    b4. |
    <a c>8( <g b>) <a c> |
    b4. |
    <a c>8( <g b>) <a c> |
    b4. |
    b4.\prall ^\trillNatural |
    a4.\prall |
    g4.\prall |
    
    \barNumberCheck 41
    fs4.\prall |
    e4.\prall |
    ds4.\prall |
    e4.\prall |
    R4. |
    r4 <ds fs a>8-. |
    << { gs!8( e) a-. } \\ { <b, e>4 <cs e>8-. } >> |
    << { gs'( a) fs-. } \\ { e4 ds8-. } >> |
    
    \barNumberCheck 49
    \tuplet 8/6 { e16->-\slurShapeC ^( e' ds cs b a gs fs } |
    \tuplet 8/6 { e16-> b' a gs fs e ds cs } |
    \stemUp
    \tuplet 8/6 { \beamPositionsA b16-> e ds cs \staffDown b a gs fs } |
    \tuplet 9/6 { e16^> b' a gs fs e ds cs b } |
    e4.^>) |
  }
  \repeat volta 2 {
    \voiceOne e16-.[ s gs-. s b-. s] |
    \staffUp e16-.[ s gs-. s b-. s] |
    e16[-\slurShapeA ( gs b, e] s8 |
    
    \barNumberCheck 57
    e,16[ gs b, e] s8 |
    \staffDown e,16[ gs] s8. \hideNoteHead b,16) |
    \staffUp \oneVoice R4. |
    <gs'' b d f>8(\arpeggio e' d |
    \tag layout { c8-\insideSlur \prallprall } \tag midi { c\prall } b a) |
    <gs b d f>8(\arpeggio e' d |
    \tag layout { c8-\insideSlur \prallprall } \tag midi { c\prall } b a) |
    << 
      { \voiceOne g8( e') g,_\( | } 
      \new Voice { \voiceFour e4. | } 
    >>
    
    \barNumberCheck 65
    % no trill in MIDI to avoid barcheck warning
    \oneVoice \tag layout { \grace { a32( } g8)\trill } \tag midi { g8\trill }
      f\) d'(~ |
    << 
      { \voiceOne d8 e) g,_\( | } 
      \new Voice { \voiceFour e4. | } 
    >>
    % same as measure 65
    \oneVoice \tag layout { \grace { a32( } g8)\trill } \tag midi { g8\trill }
      fs!\) d'(~ |
    d8 ef) c\( |
    \grace { d32( } c8)\trill b\) d(~ |
    d8 ef) c\( |
    \grace { d32( } c8)\trill b\) g'(~ |
    g8 af) f\( |
    
    \barNumberCheck 73
    \grace { g32( } f8)\trill e\) g(~ |
    g8 af) f\( |
    \grace { g32( } f8)\trill e\) c'(~ |
    c8 b) d,(~ |
    d8 c) f(~ |
    f8 e) a,_\( |
    \grace { b32( } a8)\trill gs!4\) |
    <d' f>8(^\aTempo <c e>) <d f>-. |
    
    \barNumberCheck 81
    e4. |
    <d f>8( <c e>) <d f>-. |
    e4. |
    <d f>8( <c e>) <d f>-. |
    e4. |
    e4.\prall ^\trillNatural |
    d4.\prall |
    c4.\prall |
    
    \barNumberCheck 89
    b4.\prall |
    a4.\prall |
    gs!4.\prall |
    a4.\prall |
    R4. |
    r4 <e gs b d>8-. |
    << { cs'!8( a) d-. } \\ { <e, a>4 <d fs a>8-. } >> |
    << { cs'8( d) b-. } \\ { <e, a>4 <e gs>8-. } >> |
    
    \barNumberCheck 97
    cs'16( e a, cs e, a |
    cs16 e a, cs e, a |
    cs16 e a, cs e, a) |
    \mergeDifferentlyDottedOn
    << { cs4. } \\ { cs16( b a g fs e) } >> |
    fs'16( a d, fs a, d |
    fs16 a d, fs a, d |
    fs16 a d, fs a, d |
    fs16 a d, fs a, d |
    
    \barNumberCheck 105
    fs16 a d, fs a, fs' |
    e16 a cs, e a, e' |
    d16 a' gs fs e d |
    cs16 fs e d cs b |
    cs16 e a cs, b gs') |
    \tuplet 9/6 { a,16->-\slurShapeE ( a' gs fs e d cs b a } |
    \tuplet 8/6 { \stemDown e'16-> d cs b a gs fs e } |
    \tuplet 8/6 { \stemNeutral a16-> gs fs e d cs b a } |
    
    \barNumberCheck 113
    \tuplet 8/6 { e'16-> d cs b a gs fs e } |
    a4.->) |
  }
}

leftHandUpper = \relative {
  \repeat volta 2 {
    s4. * 40 |
    
    \barNumberCheck 41
    s4. * 4 |
    \voiceThree r8 ds( e |
    fs8 a-. b-.) |
    s4. * 2 |
    
    \barNumberCheck 49
    s4. * 5 |
  }
  \repeat volta 2 {
    s4. * 3 |
    
    \barNumberCheck 57
    s4. * 8 |
    
    \barNumberCheck 65
    s4. * 3 |
    d4-\slurShapeD ( ef8~ |
    \once \omit Accidental <c ef> d4) |
    d4-\slurShapeD ( ef8~ |
    \once \omit Accidental <c ef>8 d4) |
    \clef treble g4( af8~ |
    
    \barNumberCheck 73
    \once \omit Accidental <f af>8 g4) |
    g4( af8~ |
    \once \omit Accidental <f af>8 g4) |
    s4. * 5 |
    
    \barNumberCheck 81
    s4. * 8 |
    
    \barNumberCheck 89
    s4. * 4 |
    r8 gs,( a |
    b8 d) b-. |
    s4. * 2 |
    
    \barNumberCheck 97
    s4. * 16 |
    
    \barNumberCheck 113
    s4. * 2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R4. * 2 |
    a'16( gs a e cs a |
    e'16 ds e b gs e |
    a,4.) |
    \tag layout { a'4.\prallprall } \tag midi { a4.\prall } |
    \tag layout { a4.\prallprall } \tag midi { a4.\prall } |
    \tag layout { a4.\prallprall } \tag midi { a4.\prall } |
    
    \barNumberCheck 9
    \tag layout { a4\prallprall } \tag midi { a4\prall } r8 |
    <gs d' f>4._(\arpeggio |
    <a c e>4.) |
    <gs d' f>4._(\arpeggio |
    <a c e>4.) |
    \clef treble <ds fs a>4.( |
    <e gs>4.) |
    \clef treble <ds fs a>4.( |
    
    \barNumberCheck 17
    <e gs>4) d!8( |
    <cs! g'>4. |
    <d g>4.) |
    <cs! g'>4.( |
    <d g>4.) |
    <cs e a>4. |
    \clef bass <b d>4 <c e>8( 
    <b d>4) <c e>8 |
    
    \barNumberCheck 25
    e,,4. |
    \override Parentheses.font-size = #-2
    \slashedGrace { <\parenthesize e ds'-\slurShapeG \=1(>8*1/4~ }
      <e e'\=1)>4. |
    \slashedGrace { <\parenthesize e ds'-\slurShapeG \=1(>8*1/4~ }
      <e e'\=1)>4. |
    \slashedGrace { <\parenthesize e ds'-\slurShapeG \=1(>8*1/4~ }
      <e e'\=1)>4. |
    \slashedGrace { <\parenthesize e ds'-\slurShapeG \=1(>8*1/4~ }
      <e e'\=1)>4. |
    <e f'>4. |
    \slashedGrace { <\parenthesize e ds'-\slurShapeG \=1(>8~ } <e e'\=1)>4. |
    \clef treble <ds'' fs!>4. |
    
    \barNumberCheck 33
    <e g>8( <ds fs>) <e g> |
    <ds fs>4. |
    <e g>8( <ds fs>) <e g> |
    <ds fs>4. |
    <e g>8( <ds fs>) <e g> |
    <d! fs>8( <c e>) <d fs>-. |
    <c e>8( <b d>) <c e>-. |
    \clef bass <b d>8( <a c>) <b d>-. |
    
    \barNumberCheck 41
    <a c>8( <g b>) <a c>-. |
    <g b>8( <fs a>) <g b>-. |
    <fs a>8( <e g>) <fs a>-. |
    <e g>8( <ds fs>) <e g>-. |
    \voiceTwo b4.~ |
    b4. |
    \oneVoice <e, e'>4 <a e' a>8-. |
    <b e b'>4 <b fs' a>8-. |
    
    \barNumberCheck 49
    e,4.->~ |
    e4.~ |
    e4.~ |
    \voiceTwo e4. |
    e4.-> |
  }
  \repeat volta 2 {
    \voiceTwo s16[ e'-. s gs-. s b-.] |
    \staffUp s16[ e-. s gs-. s b-.] |
    s4 gs16[ b] |
    
    \barNumberCheck 57
    s4 \staffDown gs,16[ b] |
    s8 b,16[ e gs, b] |
    \oneVoice e,4 r8 |
    <gs' d' f>4._(\arpeggio |
    <a c e>4.) |
    <gs d' f>4._(\arpeggio |
    <a c e>4.) |
    <cs,! g' a>4.\arpeggio |
    
    \barNumberCheck 65
    <d g a d>4.\arpeggio |
    <cs g' a>4.\arpeggio |
    <d g a d>4.\arpeggio |
    <<
      { \hideNoteHead c'4.-\tieShapeA _~ | \hideNoteHead c8 s4 | }
      \\
      { \voiceTwo <fs, c'>4.( | \moveAccidentalA g4.) | }
    >> 
    <<
      { \hideNoteHead c4.-\tieShapeA _~ | \hideNoteHead c8 s4 | }
      \\
      { \voiceTwo <fs, c'>4.( | \moveAccidentalA g4.) | }
    >> 
    \clef treble 
    <<
      % 2nd measure, bar 73
      { \hideNoteHead f'4.-\tieShapeB _~ | \hideNoteHead f8 s4 | }
      \\
      { \voiceTwo <b, f'>4.( | \moveAccidentalB c4.) | }
    >> 
    <<
      { \hideNoteHead f4.-\tieShapeB _~ | \hideNoteHead f8 s4 | }
      \\
      { \voiceTwo <b, f'>4.( | \moveAccidentalB c4.) | }
    >> 
    <gs'! b>4.( |
    a4.) |
    \clef bass <d,, a' d>4. |
    <e b' e>4.\arpeggio |
    \clef treble <gs' b>4. |
    
    \barNumberCheck 81
    <a c>8( <gs b>) <a c>-. |
    <gs b>4. |
    <a c>8( <gs b>) <a c>-. |
    <gs b>4. |
    <a c>8( <gs b>) <a c>-. |
    <g b>8( <f a>) <g b>-. |
    <f a>8( <e g>) <f a>-. |
    <e g>8( <d f>) <e g>-. |
    
    \barNumberCheck 89
    <d f>8( <c e>) < d f>-. |
    <c e>8( <b d>) <c e>-. |
    \clef bass <b d>8( <a c>) <b d>-. |
    <a c>8( <gs! b>) <a c>-.|
    \voiceTwo e4.~ |
    e4. |
    \oneVoice <a, a'>4 <d a'>8-. |
    <e a cs>4 <e b'>8-. |
    
    \barNumberCheck 97
    a,4. |
    \tag layout { a'4.\prallprall } \tag midi { a\prall } |
    \tag layout { a4.\prallprall } \tag midi { a\prall } |
    \tag layout { a4.\prallprall } \tag midi { a\prall } |
    d4. |
    \tag layout { d4.\prallprall } \tag midi { d\prall } |
    \tag layout { d4.\prallprall } \tag midi { d\prall } |
    \tag layout { d4.\prallprall } \tag midi { d\prall } |
    
    \barNumberCheck 105
    d4.( |
    cs4. |
    b4 e8) |
    <a,, a'>4 <d a'>8-. |
    <e a cs>4 <e b'>8-. |
    a,4.->~ |
    a4.~ |
    a4.~ |
    
    \barNumberCheck 113
    a4. |
    a4.-> |
  }
}

leftHand = {
  \global
  \clef bass
  <<
    \new Voice \leftHandUpper
    \new Voice \leftHandLower
  >>
}

dynamics = {
  \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. * 7 |
    
    \barNumberCheck 9
    s4. |
    s4\f\> s8\! |
    s4.\p |
    s4\f\> s8\! |
    s4\p s8\f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s4\p |
    
    \barNumberCheck 17
    s4 s8-\tweak X-offset -1 \f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s\p s-\tweak X-offset -1 \mf |
    s4. * 2 |
    
    \barNumberCheck 25
    \grace { s8\> } s4\! s8\f |
    s4. * 5 |
    \grace { s8\> } s4.\! |
    \tag layout { s8\sf } \tag midi { s8\f } s4\p |
    
    \barNumberCheck 33
    s4. * 3 |
    s4.\mf |
    s4. * 4 |
    
    \barNumberCheck 41
    s4. * 4 |
    s4.\f |
    s4. * 3 |
    
    \barNumberCheck 49
    s4. * 5 |
  }
  \repeat volta 2 {
    s4.\f |
    s4. * 2 |
    
    \barNumberCheck 57
    s4. * 3 |
    s4.\f\> |
    s4.\p |
    s4.\f\> |
    s4.\p |
    s4. |
    
    \barNumberCheck 65
    s4 s8\f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s4\p |
    
    \barNumberCheck 73
    s4 s8\f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s4\p |
    s4 s8\f\> |
    s8 s4\p |
    \grace { s32^\pocoRit } s4.|
    s4.\p |
    
    \barNumberCheck 81
    s4. * 3 |
    s4.\mf |
    s4. * 4 |
    
    \barNumberCheck 89
    s4. * 4 |
    s4.\f |
    s4. * 3 |
    
    \barNumberCheck 97
    s4.^\sempreF |
    s4. * 7 |
    
    \barNumberCheck 105
    s4. * 8 |
    
    \barNumberCheck 113
    s4. * 2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 92
    s4. * 48 |
    
    \barNumberCheck 49
    s4. * 3 |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 84 s \tempo 4. = 76 s |
    \tempo 4. = 69
    s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 92
    s4. * 3 |
    
    \barNumberCheck 57
    s4. * 56 |
    
    \barNumberCheck 113
    \tag layout { s4. * 2 }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 84 s \tempo 4. = 76 s |
          \tempo 4. = 69
          s4. |
        }
        {
          \tempo 4. = 80 s8 \tempo 4. = 69 s \tempo 4. = 60 s |
          \tempo 4. = 50
          s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4. * 7 \break
  s4. * 10 \break
  s4. * 9 \break
  \grace { s32 } s4. * 9 \break
  s4. * 10 \break
  s4. * 8 \pageBreak
  
  % page 2
  s4. * 10 \break
  s4. * 10 \break
  s4. * 12 \break
  s4. * 12 \break
  s4. * 9 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 9)
         (padding . 1))
  } <<
    \new Staff = "upper" \rightHand
    \new Dynamics \dynamics
    \new Staff = "lower" \leftHand
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \tempi >>
  >>
  \midi {}
}
