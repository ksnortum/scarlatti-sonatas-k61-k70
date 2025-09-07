%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in F♯ minor"
  opus = "K.67"
  source = "https://s9.imslp.org/files/imglnks/usimg/5/5c/IMSLP626854-PMLP333824-Sonata_K._67_(as_L._32).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (-0.25 . 1.25))
                        ((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'((0 . -1) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (-0.25 . 1.75))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 4/4
  \key fs \minor
  \beamQuarterNotes.44
}

rightHand = \relative { 
  \global
  \repeat volta 2 {
    r16 fs'( a fs  cs') \offsetPositions #'(0 . 1) cs( es cs  fs fs, a fs
      cs' cs, es cs |
    fs8) <fs a>( gs) cs-.  a-. a'-. gs( cs,) |
    a8-. fs'-. d-. b-.  gs-. e'!-. cs-. a'-. |
    <<
      { r8 a->(~ a[ gs] a4-.) r | }
      \\
      { fs16( gs a a,  d cs d e  cs8[) cs]( b) e-. | }
    >> 
    \stemUp cs8-. a-. b( e,)  \stemNeutral <b' d>-. q( cs) fs-. |
    d8-. b-. cs( fs,)  <cs' e> q( ds) gs-. |
    e8-. cs-. ds( gs,)  es-. cs'-. a-. fs'-. |
    d!8-. b!-. gs-. e'!-.  \stemUp cs-. a-. fs-. d'-. |
    
    \barNumberCheck 9
    b8-. gs-. es-. cs'-.  a16^( b cs cs, 
    << 
      { \voiceOne cs'8 b } 
      \new Voice { \voiceFour fs16 es! fs gs } 
    >> |
    \override Parentheses.font-size = #-1
    \oneVoice \stemDown <\parenthesize es cs'>16) \offsetPositions #'(-1 . 0)
      cs'( es cs  gs' gs, bs gs  \stemNeutral cs gs es gs  cs es gs, cs |
    es,16 gs) r8 r4 r2 |
  }
  \repeat volta 2 {
    r16 cs( es cs  gs' gs, bs gs  cs8) cs( a) a'-. |
    gs8-. cs,-. as-. fs'-.  d-. b( cs) fs-. |
    ds8-. b-. g-. g'-.  fs b( gs) e-. |
    cs8-. a( b) e-.  cs-. a'( fs) d-. |
    b8-. gs'( es) cs-. \stemNeutral a16( fs a fs  cs') cs( e cs |
    
    \barNumberCheck 17
    fs16 fs, a fs  cs' cs, es cs  fs8) <fs a>( gs) cs-. |
    a8-. a'-. gs( cs,)  a16( cs d fs  a, fs' gs, es' |
    fs16 fs, a fs  cs') cs( e! cs  fs fs, a fs  gs8) cs-. |
    a8-. a'-. gs( cs,)  a16( cs d fs,  a fs gs es) |
    fs16( cs' d fs  a, fs' gs, es'  fs cs a cs  fs a cs, fs |
    a,16 cs fs, a) r4 r2 |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \override Parentheses.font-size = #6
  \repeat volta 2 {
    \parenthesize <fs, fs'>4 r r2 |
    r16 fs'( a fs  cs' cs, es cs  fs fs, a fs  cs' cs, es cs |
    fs16) fs( a fs  b) b( d b  e!) e( gs e  a) a( cs a |
    d8[ cs b e])  r16 a,( cs a  e' e, gs e |
    a16 a, cs a  e' e, gs e)  r16 b''( d b  fs' fs, as fs |
    b16 b, d b  fs' fs, as fs)  r16 cs''( e cs  gs' gs, bs gs |
    cs16 cs, e cs  gs' gs, bs gs  cs) cs( es cs  fs fs, a fs |
    b!16) b_( d b  e!) e( gs e  a) a-\slurShapeA ( cs a  d d, fs d |
    
    \barNumberCheck 9
    gs16) gs( b gs  cs cs, es cs  fs8 e d b') |
    <cs, cs'>4-. r r2 |
    r8 \stemUp cs16( es  gs, cs es, gs  cs,4) r |
  }
  \repeat volta 2 {
    \stemNeutral <cs' cs'>4 r r16 cs'-\slurShapeB ( es cs  fs fs, a fs |
    cs'16 cs, es cs  fs fs, as fs  b) b_( d b  fs') fs( as fs |
    b16 b, ds b  e) e( g e  b') b-\slurShapeC ( ds b  e e, gs e |
    a16 a, cs a  e' e, gs e  a) a( cs a  d) d( fs d |
    gs16) gs( b gs  cs cs, es cs  fs8) fs,-. e!-. e'-. |
    
    \barNumberCheck 17
    d8-. d,-. cs-. cs'-.  r16 fs-\slurShapeD ( a fs  cs' cs, es cs |
    fs16 fs, a fs  cs' cs, es cs  fs8) b-. cs-. cs,-. |
    fs8-. fs' e!-. e,-.  d-. d'-.  r16 cs'( es cs |
    fs16 fs, a fs  cs' cs, es cs  fs8) b-. cs-. cs,-. |
    \stemUp fs8-. b,-. cs-. cs,-.  fs4-> r |
    r4 cs'16( fs a, cs  fs,4) r |
  }
}

dynamics = {
  \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s16\f s4..\p\< s16\f s4..\p |
    s2. s4-\tweak Y-offset 1 \f |
    s16\p s2...\cresc |
    s2\f s8 s\> s4\p |
    s4 s\f\> s2\p |
    s4 s\f\> s2\p |
    s4 s\f\> s16\p s4..\cresc |
    s1 |
    
    \barNumberCheck 9
    s2 s\f |
    s1 * 2 |
  }
  \repeat volta 2 {
    s2\f s8\p s-\tweak Y-offset 0.5 \> \tag layout { s4\! }
      \tag midi { s4\pp\! } |
    s2 s8 \tag layout { s\sf\> } \tag midi { s\mf\> } s4\! |
    s2 s8 \tag layout { s\sf\> } \tag midi { s\mf\> } s4\! |
    s8 \tag layout { s\sf\> } \tag midi { s\mf\> } s4\! s8
      \tag layout { s\sf\> } \tag midi { s\mf\> } s4\! |
    s8 \tag layout { s-\tweak Y-offset 0.5 \sf-\tweak Y-offset 1 \> }
      \tag midi { s\mf\> } s4\! s4..\< s16\! |
    
    \barNumberCheck 17
    s2\f\> s16\p s4..\cresc |
    s4 s4\f\> s\p s\< |
    s16\f s4..\p s4 s-\tweak Y-offset 1 \< |
    s4 s-\tweak Y-offset 0.5 \f-\tweak Y-offset 1 \> s16\p s4..\cresc |
    s2 s\f |
    s1 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 126
    s1 * 8 |
    
    \barNumberCheck 9
    s1 * 2 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 116 s4 \tempo 4 = 108 s \tempo 4 = 100 s2 |
  }
  \repeat volta 2 {
    \tempo 4 = 126
    s1 * 5 |
    
    \barNumberCheck 17
    s1 * 4 |
    \tag layout { s1 * 2 }
    \tag midi {
      \alternative {
        {
          s1 |
          \tempo 4 = 116 s4 \tempo 4 = 108 s \tempo 4 = 100 s2 |
        }
        {
          s2. \tempo 4 = 116 s4 |
          \tempo 4 = 108 s4 \tempo 4 = 96 s \tempo 4 = 80 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1 * 2 \break
  s1 * 2 \break
  s1 * 2 \break
  s1 * 2 \break
  s1 * 3 \pageBreak
  
  % page 2
  s1 * 2 \break
  s1 * 2 \break
  s1 * 2 \break
  s1 * 2 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 11)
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
