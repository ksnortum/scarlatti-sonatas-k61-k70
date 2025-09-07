%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in B♭ major"
  opus = "K.66"
  source = "https://s9.imslp.org/files/imglnks/usimg/c/c8/IMSLP626853-PMLP333812-Sonata_K._66_(as_L._496).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . -1) (0 . 3) (0 . -4)) \etc
slurShapeB = \shape #'((0.25 . 0) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0.5) (2.75 . 0.5) (2.75 . 0))
                        ((0.25 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'((0 . 0) (0 . 0) (0 . 6) (0 . -7)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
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
  \repeat volta 2 {
    \partial 4 r16 f''-\slurShapeA ( g a |
    bf16 f d bf  f d r8 
    << 
      { \staffDown \hideNoteHead bf,8) } 
      \new Voice { \staffUp r8 } 
    >>
    \staffUp f'''8-.\noBeam  \stemDown bf,8.(\trill a32 bf |
    g'8 bf,)  bf8.(\trill a32 bf  f'8 bf,)  bf8.(\trill a32 bf |
    g'16 ef f d) \appoggiatura { d32 } ef4 \tuplet 3/2 { ef16( d c) } c4( d8) |
    \tupletOff
    \tuplet 3/2 { <bf d>16( <c ef> <d f>) } q4( <c ef>8)
      \tuplet 3/2 { q16( <bf d> <a c>) } \voiceOne c4( d8) |
    \oneVoice \tuplet 3/2 { <bf d>16( <c ef> <d f>) } q4( <c ef>8)
      \tuplet 3/2 { q16( <bf d> <a c>) } \voiceOne c4( d8) |
    \oneVoice d8-. bf'4-> bf,8(  c8-.) a'4-> \stemDown a,8( |
    bf8-.) g'4->( bf,8) \stemNeutral \acciaccatura { c }
      \tuplet 3/2 { bf16-\slurShapeB ( a g) } g4( a8) |
    d8-. bf'4-> bf,8(  c8-.) a'4-> \stemDown a,8-\slurShapeC ( |
    
    \barNumberCheck 9
    bf8-.) g'4->( bf,8) \stemNeutral \acciaccatura { c }
      \tuplet 3/2 { bf16-\slurShapeB ( a g) } g4( a8) |
    \tuplet 3/2 { <c, e>16( <d f> \sdb1 <e g>  <f a> <g bf> <a c> } <bf d>8-.)
      <a c>-. \tuplet 3/2 { <a c>16( <g bf> <f a>) } \voiceOne a4( bf8) |
    \oneVoice \tuplet 3/2 { <a c>16( <bf d> \sdb1 <c e>  <d f> <e g> <f a> }
      <g bf>8-.) <f a>-. \tuplet 3/2 { <f a>16( <e g> <d f>) } q8(~\noBeam f
      g) |
    \tuplet 3/2 { <c,, e>16( <d f> \sdb1 <e g>  <f a> <g bf> <a c> } <bf d>8-.)
      <a c>-. \tuplet 3/2 { <a c>16( <g bf> <f a>) } \voiceOne a4( bf8) |
    \oneVoice \tuplet 3/2 { <a c>16( <bf d> \sdb1 <c e>  <d f> <e g> <f a> }
      <g bf>8-.) <f a>-. \tuplet 3/2 { <f a>16( <e g> <d f>) } q8(~\noBeam f
      g) |
    \stemDown a16( f c' c,  f d a' a,  d bf f' f,  bf g d' d, |
    \stemNeutral g8 a16 bf  a8-.) g-.  a16( f c' c,  f d a' a, |
    d16 bf f' f,  bf g d' d,  g8 a16 bf  a8-.) g-. |
    
    \barNumberCheck 17
    a16( f a c  f c f a) f'4\prall
  }
  \repeat volta 2 {
    % first beat, rest is an eight in the source
    r16 c-\slurShapeD ( d e |
    f16 c a f  c a r8
    << 
      { \staffDown \hideNoteHead f,8) } 
      \new Voice { \staffUp r8 } 
    >>
    \staffUp c'''8-.\noBeam f,8.(\trill e32 f |
    d'8 f,)  f8.(\trill e32 f  c'8 f,)  f8.(\trill e32 f |
    d'16 bf c a) \appoggiatura { a32 } bf4 \acciaccatura { c8 }
      \tuplet 3/2 { bf16( a g) } g4( a8) |
    \tuplet 3/2 { <a c>16( <b d> <c ef!> } <d f>4 <c ef>8)
      \tuplet 3/2 { q16( <b d> <a c>) } \voiceOne c4( d8) |
    \oneVoice \tuplet 3/2 { <b d>16( <c ef> <d f> } <ef g>4 <d f>8)
      \tuplet 3/2 { q16( <c ef> <b d>) } \voiceOne d4( ef8) |
    \oneVoice g8-. c4-> ef,8(  d-.) bf'4-> bf,8( |
    \stemDown a8[ bf]) <a c>-. <bf d>-. \voiceOne \tupletOn \tuplet 3/2 8 {
      d16[( f \sdb1 ef  d c \sdb1 bf  a g \sdb1 f } ef32 d c bf] |
    
    \barNumberCheck 25
    \oneVoice a8[ bf]) c-. d-. \tuplet 3/2 { d16( c bf) } bf4( <a c>8) |
    \tupletOff
    \stemDown \tuplet 3/2 { <a' c>16( <bf d> <c ef>) } q4( <bf d>8)
      \tuplet 3/2 { q16( <a c> <g bf>) } q8(~\noBeam bf c) |
    \tuplet 3/2 { <c ef>16( <d f> <ef g>) } q4( <d f>8)
      \tuplet 3/2 { q16( <c ef> <bf d>) } \voiceOne d4( ef8) |
    \oneVoice \tuplet 3/2 { <c a'>16( <d bf'> <ef c'>) } q4( <d bf'>8)
      \voiceOne \tuplet 3/2 { a'16( g f) } f4( ef8) |
    \oneVoice d16-\slurShapeE ( bf f' f,  bf g d' d,  g ef bf' bf,
      ef c g' g, |
    c8 d16 ef  <bf d>8-.) <a c>-. \clef bass d16( bf f' f,  bf g d' d, |
    g16 ef bf' bf,  \stemDown ef c g' g,  \stemUp c8 d16 ef  <bf d>8-.)
      <a c>-. |
    \stemNeutral r16 d( f bf \clef treble d f bf d)  bf'4->\prall
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    \partial 4 s4 |
    s1 * 3 |
    s2 s8 \voiceFour a'( bf4) |
    s2 s8 a( bf4) |
    s1 * 3 |
    
    \barNumberCheck 9
    s1 |
    s2 s8 f8( g4) |
    s1 |
    s2 s8 f8( g4) |
    s1 * 4 |
    
    \barNumberCheck 17
    s2.
  }
  \repeat volta 2 {
    s4 |
    s1 * 3 |
    s2 s8 a( b4) |
    s2 s8 b( c4) |
    s1 |
    s2 bf8 s4. |
    
    \barNumberCheck 25
    s1 * 2 |
    s2 s8 bf( c4) |
    s2 c8[ bf]( a c) |
    s1 * 3 |
    s2.
  }
}

rightHand = {
  \global
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \repeat volta 2 {
    \partial 4 s4 |
    s1 |
    s2.. \voiceThree f'8( |
    g[ f] g a~  a4 bf) |
    s1 * 5 |
    
    \barNumberCheck 9
    s1 * 6 |
    s4 \voiceTwo \clef treble c, s2 |
    s2. \voiceThree \clef bass f,8-. e-. |
    
    \barNumberCheck 17
    s2.
  }
  \repeat volta 2 {
    s4 |
    s1 |
    s2.. c'8( |
    d8[ c] d e~  e4 f) |
    s1 * 4 |
    
    \barNumberCheck 25
    s1 * 7 |
    s2.
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \partial 4 r4 |
    r4 r8 bf16 f  bf,8-. r r \clef treble <d' f>( |
    <ef g>8) q r q(  <d f>) q r \voiceTwo d( |
    ef8 d c4)  bf8( f' bf4) |
    \oneVoice r4 f f2 |
    r4 f f2 |
    bf16_( d g, bf  e, g c, g'  a c f, a  d, f bf, d |
    \clef bass g,16 bf e, g  c, e c, c'  f,8 c' f4) |
    \clef treble bf'16_( d g, bf  e, g c, g'  a c f, a  d, f bf, d |
    
    \barNumberCheck 9
    \clef bass g,16 bf e, g  c, e c, c'  f,8 c' f4) |
    r4 c' c2 |
    r4 \clef treble c' c c |
    r4 \clef bass c, c2 |
    r4 \clef treble c' c c |
    f8-. e-. d-. c-.  bf-. a-. g-. f-. |
    e16^( c f bf,  \voiceThree f'8-.) e-. \oneVoice f8-. e-. d-. c-. |
    \clef bass bf8-. a-. g-. f-.  e16_( c f bf, \voiceTwo c4) |
    
    \barNumberCheck 17
    \oneVoice f,4 f f
  }
  \repeat volta 2 {
    r4 |
    r4 r8 f'16 c  f,8-. r r <a' c>( |
    <bf d>) q r q(  <a c>) q r \voiceTwo a( |
    bf8 a g4)  f8( c' f4) |
    \oneVoice r4 \clef treble g g2 |
    r4 g( c,2) |
    ef'16( g c, ef  a, c f, a  bf! d g, bf  ef, g c, ef |
    \clef bass f,16 ef' f, d'  f, c' f, bf f2) |
    
    \barNumberCheck 25
    f,16_( ef' f, d'  f, c' f, bf  f4 f') |
    r4 \clef treble f' f f |
    r4 f f2 |
    f4 f f2 |
    bf8-. a-. g-. f-.  ef-. d-. c-. bf-. |
    \clef bass a16( f bf ef,  \stemDown f8-.) f,-.  bf'8-. a-. g-. f-. |
    ef8-. d-. c-. bf-.  \stemNeutral a16( f bf ef,  f8-.) f-. |
    bf16 r r8 r4 r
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
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    \partial 4 s16 s8\< s16\! |
    s2.\f s8..\mf\< s32\! |
    \tag layout { s8\> } \tag midi { s8\f\> } s\! s8..\< s32\! s8\> s\!
      s8..\< s32\! |
    s2 s8 s4\> s8\! |
    s4\p\< s4\mf s8 s4\> s8\! |
    s4\p\< s4\mf s8 s4\> s8\! |
    s1\p\cresc |
    s2 \grace { s8\f  } s s4\> s8\! |
    s1\p\cresc |
    
    \barNumberCheck 9
    s2 \grace { s8\f  } s s4\> s8\! |
    s4\< s4\mf s8 s4\> s8\! |
    s2\p s8 s4\> s8\! |
    s4\< s4\mf s8 s4\> s8\! |
    s2\p s8 s4\> s8\! |
    s1\mf |
    s8.-\tweak Y-offset 1.5 \< s16\! \tag layout { s8-\tweak Y-offset 1.5 \> }
      \tag midi { s8\f\> } s\! s2-\tweak Y-offset 1 \p |
    s2 s8.-\tweak Y-offset -1.5 \< s16\! s4 |
    
    \barNumberCheck 17
    s2\< s4\f
  }
  \repeat volta 2 {
    s16 s8-\tweak Y-offset -1 \< s16\! |
    s2.-\tweak Y-offset -1.5 \f s8..\mf\< s32\! |
    \tag layout { s8\> } \tag midi { s8\f\> } s\! s8..\< s32\! s8\> s\!
      s8..\< s32\! |
    s2 s8 s4-\tweak Y-offset 2.5 \> s8\! |
    s8\p\< s4.\mf s8 s4\> s8\! |
    s8\p\< s4.\mf s8 s4\> s8\! |
    s1\f |
    s1 |
    
    \barNumberCheck 25
    s2 s8 s4\> s8\! |
    s8\p\< s4.\mf s8 s4\> s8\! |
    s8\p\< s4.\mf s8 s4\> s8\! |
    s2\f s8 s4\> s8\! |
    s1\mf |
    s8.\< s16\! \tag layout { s8\> } \tag midi { s8\f\> } s\! s2\p |
    s2 s8.\< s16\! s4 |
    s16 s8.\< s4 s\f
  }
}

tempi = {
  \once \override Score.MetronomeMark.Y-offset = 5.5
  \repeat volta 2 {
    \tempo "Allegro" 4 = 104
    \partial 4 s4 |
    s1 * 16 |
    
    \barNumberCheck 17
    \set Score.tempoHideNote = ##t
    s4 \tempo 4 = 96 s8 \tempo 4 = 88 s \tempo 4 = 80 s4
  }
  \repeat volta 2 {
    \tempo 4 = 104
    s4 |
    s1 * 7 |
    
    \barNumberCheck 25
    s1 * 7 |
    \tag layout { s2. }
    \tag midi {
      \alternative {
        { s4 \tempo 4 = 96 s8 \tempo 4 = 88 s \tempo 4 = 80 s4 }
        {
          s8 \tempo 4 = 96 s \tempo 4 = 88 s \tempo 4 = 80 s \tempo 4 = 72 s4
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \partial 4 s4 s1 * 2 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 3 \break
  s1 * 2 s2. \pageBreak
  
  % page 2
  s4 s1 * 2 \break
  s1 * 3 \break
  s1 * 2 \break
  s1 * 3 \break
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
