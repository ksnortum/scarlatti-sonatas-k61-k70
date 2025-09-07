%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in B♭ major"
  opus = "K.70"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/f/f3/IMSLP626857-PMLP333860-Sonata_K._70_(as_L._50).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0.25) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 4/4
  \key bf \major
}

rightHandUpper = \relative { 
  \beamQuarterNotes.44
  \repeat volta 2 {
    bf'16( f bf c  d bf d ef  f4) r8 bf,-. |
    a16( c bf d  c ef d f  ef f c ef  d f a, c |
    bf16 d f, a  g bf d, f)  ef'( g bf, d  c f a, c |
    bf16 d f, a  g bf a c)  bf( f bf c  d bf d ef |
    f4) r8 bf,-.  a16( c bf d  c ef d f |
    ef16 f c ef  d f e g  f a g bf)  a,( c bf d |
    c8-.) c'-. c,-. bf'-.  c,-. a'-. c,-. g'-. |
    f8-. e-. d-. c-.  bf'-. a-. g-. f-. |
    
    \barNumberCheck 9
    e16( g c, b  c g' c, b  c g' c, b  c g') bf,( a |
    bf16 g' bf, a  bf g' bf, a  bf g' bf, a  bf g') a,-\slurShapeA ( g |
    a16 f' a, g  a f' a, g  a f' a, g  a f') g,( f |
    \stemDown g16 e' g, f  g e' g, f  g e' g, f  g d' c bf |
    a16 f' d bf  a g' g, e'  f c a f)  g'( c c, e |
    f16 c a f  g g' e c  f c a f  \voiceFour a f) bf f |
    a16 f bf g  a f bf g  a f bf g  c a bf g |
    a16 f bf g  a f bf g  a4 \oneVoice r |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    f16( c f g  a f a bf  c4) r8 f,-. |
    ef!16( c ef f  g c, g' a  bf4) r8 g-. |
    f16( d f g  a f a b  cs a cs d  e cs e f |
    \stemDown g16 a e g  f a cs, e  d f a, c  bf! d f, a |
    \stemNeutral g16 bf e, g  f a cs, e)  d'( f a, c!  bf cs d e |
    a,16 g' f e  f d e cs  d a d e  fs d fs g |
    a4) r16 fs( g a  d,8-.) d'-. d,-. c'-. |
    d,8-. bf'-. c,-. a'-.  \stemDown bf,16( d fs, a  g g' a, c |
    
    \barNumberCheck 25
    bf16 d c ef!  d f e g  f) c'( f, e  f c' f, e |
    f16 c' f, e  f c') ef,( d  ef c' ef, d  ef c' ef, d |
    ef16 c' ef, d  ef c') d,( c  d bf' d, c  d bf' d, c |
    d16 bf' d, c  d bf') c,( bf  c a' c, bf c a' c, bf |
    c16 a' c, bf  c g' f ef  d bf' g ef  d c' c, a' |
    bf16 f d bf  c f f, a)  bf'( f d bf  c f f, a |
    \stemNeutral bf16 d, c' ef,  bf' d, a' c,  bf' d, c' ef,  d' f, c' ef, |
    bf'16 d, c' ef,  bf' d, a' c,  <d f bf>4->) r |
  } 
}

rightHandLower = \relative {
  \beamQuarterNotes.44
  \repeat volta 2 {
    s1 * 8 |
    
    \barNumberCheck 9
    s1 * 5 |
    s2.. \voiceOne d''8^\nonLegato |
    f8 d f g  f g a g |
    f8 g f e  f4-> s |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    s1 * 16 |
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHand = \relative {
  \global
  \beamQuarterNotes.44
  \clef bass
  \repeat volta 2 {
    bf,4-> r  bf16( f bf c  d bf d ef |
    f8-.) g-. a-. f-.  g8-. a-. bf-. f-. |
    \stemDown g8-. d-. ef-. bf-.  c'-. g-. a-. f-. |
    \stemNeutral g8-. d-. ef-. f-.  bf,4-> r |
    bf16( f bf c  d bf d ef  f8-.) g-. a-. f-. |
    g8-. a-. bf,-. c-.  d-. e-. f-. g-. |
    a16( c f, a  g bf e, g  f a d, f  e g c, e |
    a16 c g bf  f a e g  d f c e  bf d c bf |
    
    \barNumberCheck 9
    c4) c c r |
    c4 c c r |
    c4 c c r |
    c,4 c c r8 e'( |
    f8-.) bf-. c-. c,-.  f-. f,-. c'-. c,-. |
    f4-> c-> f-> r8 c-. |
    f8-. c-. f-. c-.  f4-> r8 c-. |
    f8-. c-. f-. c-.  f4-> r |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    r2 f'16( c f g  a f a b |
    c4) r  g16( d g a  bf g bf cs |
    % third beat, e is ef in source
    d4) r  a16( e a b  cs a cs d |
    e8-.) cs-. d-. a-.  bf-. f-. g-. d-. |
    e8-. cs-. d-. a-.  bf-. f-. g-. gs-. |
    cs8-. d-. a'-. a,-.  \stemDown d4(~ d16 a d e |
    fs16 d fs g  a c bf a  bf d g, bf  a c fs, a |
    g16 bf e, g  fs a d, fs  g8-.) d-. ef-. f-. |
    
    \barNumberCheck 25
    g8-. a-. bf-. c-.  f,4 f |
    f4 r f f |
    f4 r f f |
    \stemNeutral f4 r f, f |
    f4 r8 a'(  bf-.) ef,-. f-. f,-. |
    bf4-> r8 f'-.  bf,4-> r8 f-. |
    bf4-> r8 f-.  bf-. f-. bf-. f-. |
    bf8-. f-. bf-. f-.  bf4-> r |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s1\f |
    s1 * 7 |
    
    \barNumberCheck 9
    s2.. s8\p |
    s1 * 2 |
    s1\cresc |
    s1-\tweak Y-offset 0.5 \f |
    s1 * 3 |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    s1\f |
    s1 * 5 |
    s2 s16 s4..\p |
    s2 s\f |
    
    \barNumberCheck 25
    s1 |
    s4. s8\p s2 |
    s1 |
    s2 s\cresc |
    s2 s-\tweak Y-offset 1 \f |
    s1 * 3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 132
    s1 * 8 |
    
    \barNumberCheck 9
    s1 * 7 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 120 s4 \tempo 4 = 112 s \tempo 4 = 104 s2 |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    \tempo 4 = 132
    s1 * 8 |
    
    \barNumberCheck 25
    s1 * 6 |
    \tag layout { s1 * 2 }
    \tag midi {
      \alternative {
        {
          s1 |
          \tempo 4 = 120 s4 \tempo 4 = 112 s \tempo 4 = 104 s2 |
        }
        {
          s2. \tempo 4 = 120 s4 |
          \tempo 4 = 112 s4 \tempo 4 = 100 s \tempo 4 = 80 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s1 * 2 \break
  s1 * 2 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \pageBreak
  
  % page 2
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 2 \break
  s1 * 2 \break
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
