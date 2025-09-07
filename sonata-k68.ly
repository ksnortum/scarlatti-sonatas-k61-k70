%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in E♭ major"
  opus = "K.68"
  source = "https://s9.imslp.org/files/imglnks/usimg/8/8d/IMSLP626856-PMLP333836-Sonata_K._68_(as_L._114).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.4)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -0.3) (0 . -0.4))
                      ) \etc
slurShapeD = \shape #'((0.25 . 0) (0.25 . 0) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'((0 . 0) (0 . 0.5) (0 . 0) (0 . 0)) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . -0.5) (0 . 0)) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (0 . 0) (0 . -0.4)) \etc
slurShapeH = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.25 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeI = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . -0.3) (0 . -0.4))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key ef \major
}

rightHand = \relative {
  \global
  \repeat volta 2 {
    ef'32( d ef16) g8-. bf-. |
    ef4. |
    g,32( f g16) bf8-. ef-. |
    g4. |
    bf,32( a bf16) ef8-. g-. |
    bf4.-\slurShapeA (~ |
    bf16 af! g f ef d |
    c16 bf) bf8( af~ |
    
    \barNumberCheck 9
    af32 g f16) g8-. r |
    g'32( f g16) bf8-. d,-. |
    ef32( d ef16) g8-. bf,-. |
    c32( bf c16) ef8-. g,-. |
    af16.-\slurShapeB (\prall g32 af16. bf32 g16. af32 |
    \tag layout { \appoggiatura { g32 } f4.)\prallprall }
      \tag midi { \appoggiatura { g32 } f4.)\prall } |
    <ef' g>4 <d f>8-. |
    <c ef>4 <bf d>8-. |
    
    \barNumberCheck 17
    \stemDown <af c>4 <g bf>8-. |
    \stemUp af16.-\slurShapeC (\prall g32 af16. f'32 af,16. g32 |
    \tag layout { \appoggiatura { g32 } f4.)\prallprall }
      \tag midi { \appoggiatura { g32 } f4.)\prall } |
    \stemNeutral d'32( c d16) f8-. d-. |
    c32( bf c16) f8-. c-. |
    bf32( a bf16) f'8-. bf,-. |
    \stemUp \grace { a32[( bf] } \afterGrace 15/16 bf4)(\trill { a32[ bf] }
      a8-.) |
    \stemNeutral df32( c df16) f8-. df-. |
    
    \barNumberCheck 25
    c32( b c16) f8-. c-. |
    bf32( a bf16) gf'8-. bf,-. |
    a32( g a16) f'8-. f,-. |
    gf32( f gf16) ef'8-. gf,-. |
    f32( e f16) a8-. c-. |
    ef32( d ef16) a8-. c-. |
    \grace { ef,32( } ef4.)~\startTrillSpan |
    ef4.~ |
    
    \barNumberCheck 33
    \afterGrace 15/16 ef4. { d32[\stopTrillSpan ef] } |
    r16 d-. ef32( f g a bf8-.) |
    a16.( g32 f8 ef) |
    \grace { d32[( ef] } \afterGrace 15/16 ef4)(\trill { d32[ ef] } d8-.) |
    d32( c d16) f8-. a,-. |
    bf32( a bf16) d8-. f,-. |
    g32( f g16) bf8-. d,-. |
    ef16.(\prall d32 ef16. c'32 ef,16. d32) |
    
    \barNumberCheck 41
    \appoggiatura { ef32 } d8-\slurShapeD (\trill c) f-. |
    gf32( f gf16) bf8-. gf-. |
    f32( e f16) bf8-. f-. |
    ef32( d! ef16) c'8-. ef,-. |
    df32( c df16) bf'8-. df,-. |
    c32( bf c16) gf'8-. bf,-. |
    << { f''4. } \\ { a,8-. bf16(\prall a) bf8-. } >> |
    c32( d ef16) d8( c)\prall |
    
    \barNumberCheck 49
    bf32( a bf16) d8-. f-. |
    bf,4. |
    bf32( a bf16) d8-. f-. |
    bf4.-\slurShapeE (~ |
    \set subdivideBeams = ##t
    bf16 a32 g  f ef d c bf8~ |
    bf16. c32) \tag layout { c8.(\prallprall } \tag midi { c8.(\prall } bf16) |
    bf16-\slurShapeF ( a32 g  f ef d c bf8~ |
    bf16. c32) \tag layout { c8.(\prallprall } \tag midi { c8.(\prall } bf16) |
    
    \barNumberCheck 57
    bf4. |
  }
  \repeat volta 2 {
    bf32( a bf16) d8-. f-. |
    bf4. |
    bf32( a bf16) d8-. f-. |
    bf4.~ |
    \set subdivideBeams = ##f
    bf16 bf( af! g f ef |
    \stemDown d16 c bf af g f) |
    \stemNeutral ef32( d ef16) g8-. bf-. |
    
    \barNumberCheck 65
    ef4. |
    g,32( f g16) bf8-. ef-. |
    g4.(~ |
    g16 f ef d c bf |
    af16 g f8 g) |
    ef8(\prall d16 ef c8-.) |
    ef'32( d ef16) g8-. bf,-. |
    c32( b c16) ef8-. g,-. |
    
    \barNumberCheck 73
    af32( g af16) c8-. ef,-. |
    f16.-\slurShapeG (\prall e32 f16. g32 ef16. f32 |
    \tag layout { \appoggiatura { ef8 } d4.)\prallprall }
      \tag midi { \appoggiatura { ef8 } d4.)\prall } |
    c'32( b c16) g'8-. c,-. |
    df32( c df16) af'8-. b,-. |
    c32( b c16) g'8-. c,-. |
    df32( c df16) af'8-. b,-. |
    c32( b c16) g'8-. a,-. |
    
    \barNumberCheck 81
    bf!32( a bf16) f'8-. g,-. |
    af!32( g af16) ef'8-. fs,-. |
    g32( fs g16) d'8-. f,-. |
    ef32( d ef16) c'8-. ef,-. |
    f32( e f16) c'8-. f,-. |
    g32( f g16) c8-. g-. |
    a32( g a16) f'8-. a,-. |
    bf32( a bf16) f'8-. bf,-. |
    
    \barNumberCheck 89
    c32( bf c16) f8-. c-. |
    d!32( c d16) bf'8-. d,-. |
    ef32( d ef16) bf'8-. ef,-. |
    f32( ef f16) bf8-. f-. |
    g32[( f ef16])  af32[( g f16])  bf32[( af g16]) |
    c16.( bf 32 af16. g32 f16. ef32 |
    d16. c32 bf16. af32 g16. f32 |
    g16. bf32 af16. g32 f16. ef32) |
    
    \barNumberCheck 97
    d8(\prall c16 d bf8-.) |
    g'32( f g16) bf8-. d,-. |
    ef32( d ef16) g8-. bf,-. |
    c32( bf c16) ef8-. g,-. |
    af16.-\slurShapeI (\prall g32 af16. bf32 g16. af32 |
    \tag layout { \appoggiatura { g16 } f4.)\prallprall }
      \tag midi { \appoggiatura { g16 } f4.)\prall } |
    g''32( f g16) bf8-. d,-. |
    ef32( d ef16) g8-. bf,-. |
    
    \barNumberCheck 105
    c32( bf c16) ef8-. g,-. |
    af16.(\prall g32 af16. bf32 g16. bf32 |
    ef16.) ef,32( g8 f-.)\prall |
    ef32( d ef16) g8-. bf-. |
    ef4. |
    g,32( f g16) bf8-. ef-. |
    g4. |
    bf,32( a bf16) ef8-. g-. |
    
    \barNumberCheck 113
    bf4.(~ |
    \set subdivideBeams = ##t
    bf32 af g f  ef d c bf  af g f ef |
    d32 ef f g \tag layout { f8.-\insideSlur \prallprall }
      \tag midi { f8.\prall } ef16) |
    ef4. |
  }
}

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    ef4. |
    ef32( d ef16) g8-. bf-. |
    ef4. |
    ef,32( d ef16) g8-. bf-. |
    ef4. |
    ef,32( d ef16) g8-. bf-. |
    ef8( f g |
    af16 g) f8( bf, |
    
    \barNumberCheck 9
    ef,4) \clef treble ef'8-. |
    ef'4 bf8-. |
    c4 g8-. |
    af4 ef8-. |
    f8( d ef |
    bf4.) |
    g'32( f g16) bf8-. bf,-. |
    c32( bf c16) ef8-. g,-. |
    
    \barNumberCheck 17
    \clef bass af32( g af16) c8-. ef,-. |
    f8( d ef |
    bf4.) |
    bf''4 bf8-. |
    a4 a8-. |
    g4 g8-. |
    f4( f,8-.) |
    \clef treble bf'4 bf8-. |
    
    \barNumberCheck 25
    af!4 af8-. |
    gf4 gf8-. |
    f4 f8-. |
    ef8-. c-. bf-. |
    a8-. c-. ef-. |
    R4. |
    \clef bass f,32( e f16) a8-. c-. |
    \clef treble ef32( d ef16) f8-. a-. |
    
    \barNumberCheck 33
    c32( bf a g) f8-. ef-. |
    d4 \clef bass d8-. |
    ef8( f f,) |
    bf,4( bf'8-.) |
    \clef treble bf'4 f8-. |
    g4 d8-. |
    ef4 \clef bass bf8-. |
    c8( a bf |
    
    \barNumberCheck 41
    f4.) |
    ef'4 ef8-. |
    df4 df8-. |
    c4 c8-. |
    bf4 bf8-. |
    ef,4 ef8-. |
    ef4 d!8-. |
    \stemDown ef8( f f, |
    
    \barNumberCheck 49
    \stemNeutral bf4.) |
    bf32( a bf16) d8-. f-. |
    bf4. |
    bf32( a bf16) d8-. f-. |
    \clef treble bf4-> d,8( |
    ef8 f \clef bass f,) |
    bf,4 d8( |
    \stemDown ef8 f f, |
    
    \barNumberCheck 57
    \stemNeutral bf4.) |
  }
  \repeat volta 2 {
    bf4. |
    bf32( a bf16) d8-. f-. |
    bf4. |
    \clef treble bf32( a bf16) d8-. f-. |
    bf8-. r16 bf( af! g |
    f16 ef d c bf af |
    g4.) |
    
    \barNumberCheck 65
    \clef bass ef32( d ef16) g8-. bf-. |
    ef4. |
    \clef treble c32( b c16) ef8-. g-. |
    c8.( bf16 af g |
    f16 ef d c b g |
    c4.) |
    c'4 g8-. |
    af4 ef8-. |
    
    \barNumberCheck 73
    f4 c8-. |
    d8_( b c |
    \clef bass g4 g,8-.) |
    ef''4 ef8-. |
    f4 f8-. |
    ef4 ef8-. |
    f4 f8-. |
    ef4 ef8-. |
    
    \barNumberCheck 81
    d4 d8-. |
    c4 c8-. |
    b4 b8-. |
    <af c>4 q8-. |
    q4 q8-. |
    <e g bf c>4 q8-. |
    <ef! f a c>4 q8-. |
    <df f bf>4 q8-. |
    
    \barNumberCheck 89
    <a ef' f a>4 q8-. |
    <af'! bf d!>4 q8-. |
    <g bf ef>4 q8-. |
    <d af' bf d>4 q8-. |
    << 
      { \voiceTwo ef8-\slurShapeH ( f g | af bf c | } 
      \new Voice { \voiceThree ef4.~ | ef4. | } 
    >>
    \oneVoice bf8 c d |
    ef8 c af |
    
    \barNumberCheck 97
    bf,4.) |
    ef'4 bf8-. |
    c4 g8-. |
    af4 ef8-. |
    f8( d ef |
    bf4.) |
    \clef treble ef''4 bf8-. |
    c4 g8-. |
    
    \barNumberCheck 105
    af4 ef8-. |
    f8( d ef |
    \clef bass <af, c>8-.) bf( bf,8-.) |
    ef4. |
    ef32( d ef16) g8-. bf-. |
    ef4. |
    ef,32( d ef16) g8-. bf-. |
    ef4. |
    
    \barNumberCheck 113
    ef,32( d ef16) g8-. bf-. |
    ef4. |
    af,8( bf bf, |
    ef4.) |
  }
}

dynamics = {
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s32\f s16.\p s4 |
    s4. |
    s4.-\tweak Y-offset 1 \cresc |
    s4. * 2 |
    s4.\f |
    s4. |
    s8 s-\tweak Y-offset 0.5 \> s\! |
    
    \barNumberCheck 9
    s4\p s8\f |
    s8 s4\p |
    s4. * 2 |
    s4.\mf |
    s4. |
    s8\f s4\p |
    s4. |
    
    \barNumberCheck 17
    s4. |
    s4.\mf |
    s4. |
    s4.-\tweak X-offset -1.5 \p |
    s4. * 4 |
    
    \barNumberCheck 25
    s4. |
    s4.\cresc |
    s4. * 2 |
    s4.\f |
    s4. |
    \tag layout { s4. } \tag midi { s4.\mf } |
    s4. |
    
    \barNumberCheck 33
    s4. |
    \tag layout { s4. } \tag midi { s4.\f } |
    s4. |
    \tag layout { s4. } \tag midi { s4.\mf } |
    s4.\p |
    s4. * 2 |
    s4.\mf |
    
    \barNumberCheck 41
    s8\> s\! s\p |
    s4. * 2 |
    s4.\cresc |
    s4. * 2 |
    s4.\mf |
    s4. |
    
    \barNumberCheck 49
    s4.\f |
    s4. * 7 |
    
    \barNumberCheck 57
    s4. |
  }
  \repeat volta 2 {
    s32-\tweak Y-offset -1.5 \f s16.-\tweak Y-offset -1.5 \p s4 |
    s4.-\tweak Y-offset 1 \cresc |
    s4. |
    s4.\f |
    s16 s8\p s8.-\tweak Y-offset 1 \cresc |
    s4. |
    s32-\tweak Y-offset -1.5 \f s16.-\tweak Y-offset -1.5 \p s4 |
    
    \barNumberCheck 65
    s4.\cresc |
    s4. |
    s4.\f |
    s16 s8\p s8.\cresc |
    s4. |
    s4.\f |
    s4.\p |
    s4. |
    
    \barNumberCheck 73
    s4. |
    s4.\mf |
    s4\> s8\! |
    s4.-\tweak Y-offset 1 \p |
    s32\f s16.\p s4 |
    s4. |
    s32\f s16.\p s4 |
    s4. |
    
    \barNumberCheck 81
    s4. * 3 |
    s4.\p |
    s4.\cresc |
    s4. * 3 |
    
    \barNumberCheck 89
    s4.\mf |
    s4.\cresc |
    s4. * 2 |
    s4.-\tweak Y-offset 1 \f |
    s4. * 3 |
    
    \barNumberCheck 97
    s4. |
    s32\f s16.\p s4 |
    s4. |
    s4 s8-\tweak Y-offset -1.5 \< |
    s4.-\tweak Y-offset -2 \mf |
    s4.-\tweak Y-offset -1 \> |
    s4.-\tweak Y-offset -1 \p |
    s4. |
    
    \barNumberCheck 105
    s4 s8\< |
    s4\mf-\tweak Y-offset 2 \< s16. s32\! |
    s4.-\tweak Y-offset 1.5 \f |
    s32\f s16.\p s4 |
    s4.\cresc |
    s4. * 3 |
    
    \barNumberCheck 113
    s4.\f |
    s4. * 3 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegretto" 4. = 69
    s4. * 48 |
    
    \barNumberCheck 49
    s4. * 7 |
    \set Score.tempoHideNote = ##t
    \tempo 4. = 63 s8 \tempo 4. = 58 s \tempo 4. = 54 s |
    
    \barNumberCheck 57
    s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 69
    s4. * 7 |
    
    \barNumberCheck 65
    s4. * 48 |
    
    \barNumberCheck 113
    s4. * 2 |
    \tag layout { s4. * 2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4. = 63 s8 \tempo 4. = 58 s \tempo 4. = 54 s |
          s4. |
        }
        {
          \tempo 4. = 60 s8 \tempo 4. = 54 s \tempo 4. = 48 s |
          \tempo 4. = 40 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4. * 5 \break
  s4. * 6 \break
  s4. * 7 \break
  \grace { s16 } s4. * 7 \break
  s4. * 6 \break
  s4. * 6 \pageBreak
  
  % page 2
  s4. * 6 \break
  s4. * 7 \break
  s4. * 7 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 7 \pageBreak
  
  % page 3
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 7 \break
  \grace { s16 } s4. * 8 \break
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
