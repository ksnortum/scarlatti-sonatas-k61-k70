%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in A minor"
  opus = "K.61"
  source = "https://ks15.imslp.org/files/imglnks/usimg/1/16/IMSLP626848-PMLP333754-Sonata_K._61_(as_L._136).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 1) (0 . 1) (0 . -1)) \etc
slurShapeB = \shape #'((0 . 0) (0 . 0) (0 . 0) (-1 . -1.5)) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 0.5) (0 . -1))
                      ) \etc
slurShapeD = \shape #'((0 . 0.25) (0 . 0) (0 . 0) (0 . 0)) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 1) (0 . 1) (0 . 1))
                      ) \etc
slurShapeF = \shape #'((0 . 0) (0 . 0) (0 . 0) (-0.5 . -0.25)) \etc

rotateHairpinA = \once \override Hairpin.rotation = #'(-12 -1 0)

moveLeftParenA = 
  \once \override Parentheses.stencils =
    #(grob-transformer 'stencils
      (lambda (grob orig)
        (cons (ly:stencil-translate-axis (car orig) -1 X) (cdr orig))))
    
moveAccidentalA = \once \override Accidental.X-offset = -2.75

%
% Music
%

global = {
  \time 2/4
  \key a \minor
}

rightHand = \relative {
  \global
  a'4. \offsetPositions #'(2 . 1) a8( |
  b8 e,4) b'8( |
  c8 a d b |
  e4 d) |
  \offsetPositions #'(0 . 2) c8(\prall b16 c  d c b a |
  gs8-.) b-. e,4( |
  a4.) \offsetPositions #'(2 . 1) a8( |
  b8 e,4) b'8( |
  
  \barNumberCheck 9
  c8 a d b |
  e4 d) |
  c8(\prall b16 a  b8-.)( gs-.) |
  a8-.[( e-. c-. a-.]) |
  \bar "||"
  a'16(^\aTempo e c' e,  a e c' e, |
  b'16 e, d' e,  b' e, d' e, |
  c'16 e, a e  d' e, b' e, |
  e'16 e, c' e,  d' e, b' e,) |
  
  \barNumberCheck 17
  c'8-\slurShapeA (\prall b16 c  d c b a |
  gs16 e gs b  e8-.) gs,-. |
  a16( e c' e,  a e c' e, |
  b'16 e, d' e,  b' e, d' e, |
  c'16 e, a e  d' e, b' e, |
  e'16 e, c' e,  d' e, b' e, |
  c'16 b c a  b a b gs |
  a8-.[)( e-. c-. a-.]) |
  \bar "||"
  
  \barNumberCheck 25
  a'4.^\aTempo \offsetPositions #'(2 . 0) a8( |
  b4.) b8( |
  c8 a d b |
  c8 d e d) |
  \offsetPositions #'(0 . 2) c8(\prall b16 c  d c b a |
  gs8-.) b-. e,4( |
  a4.) \offsetPositions #'(2 . 0) a8( |
  b4.) b8-\slurShapeC ( |
  
  \barNumberCheck 33
  c8 a d b |
  c8 d e d |
  c16 b c a  b a b gs |
  a4)_\pocoRit r |
  \bar "||"
  e'8-.^\aTempo a-\slurShapeD (~  a16 c, b a |
  b16 gs' b8~  b16) d,( c b |
  c16 e a a,  d gs b b, |
  e16 a e c  d b' f d) |
  
  \barNumberCheck 41
  c8(\prall b16 c  d c b a |
  gs16 a b gs e4) |
  e'8-. a(~  a16 c, b a |
  b16 gs' b8~  b16) d,( c b |
  c16 e a a,  d gs b b, |
  e16 a e c  d b' f d |
  c16 b c a  b a b gs |
  a8-.[) c-. e-. a-.] |
  \bar "||"
  
  \barNumberCheck 49
  a,16( e' d e  c e d e |
  b16 e d e  b e d e |
  c16 a' gs a  d, a' gs a |
  e16 a gs a  d, a' gs a) |
  c,8(\prall b16 c  d c b a |
  gs16 b a b e,4) |
  a16( e' d e  c e d e |
  b16 e d e  b e d e |
  
  \barNumberCheck 57
  c16 a' gs a  d, a' gs a |
  e16 a gs a  d, a' gs a |
  c,16 b c a  b a b gs) |
  a8-.[ c-. e-. a-.] |
  \bar "||"
  <a, c e>4 r8 q |
  \moveLeftParenA <gs b d \parenthesize e>4 r8 \moveLeftParenA q |
  <a c e>4 \moveLeftParenA <gs b d \parenthesize e> |
  <\parenthesize a c>8(\prall b16 c  d c b a |
  
  \barNumberCheck 65
  gs16 e gs b e4) |
  <a, c e>4 r8 q |
  \moveLeftParenA <gs b d \parenthesize e>4 r8 \moveLeftParenA q |
  <a c e>4 \moveLeftParenA <gs b d \parenthesize e> |
  <a c>8(\prall b16 a) <e a c>8-. <e gs b>-. |
  <c e a>4 r |
  \bar "||"
  a''16( g f e  d c b a) |
  b'16( a gs fs  e d c b) |
  
  \barNumberCheck 73
  c'16( b a c  b a gs b |
  a16 g! f! e  d c b a |
  gs16 a b gs e4) |
  a'16( g f e  d c b a) |
  b'16( a gs fs  e d c b) |
  c'16( b a c  b a gs b |
  a16 a, d b  <e, a c>8-.) <e gs b>-. |
  <\parenthesize c e a>4 r |
  \bar "||"
  
  \barNumberCheck 81
  \tuplet 3/2 8 { c'16( b \sdb1 a  e' d c } a'8-.) a,-. |
  \tupletOff
  \tuplet 3/2 { d16( c \sdb1 b  d c b } b'8-.) b,-. |
  \tuplet 3/2 { e16( d \sdb1 c  e d c  d c \sdb1 b  d c b) } |
  c8(\prall b16 c  d c b a |
  \tuplet 3/2 { gs16 fs \sdb1 e  a gs fs  b a \sdb1 gs  d' c b } |
  \tuplet 3/2 { c16 b \sdb1 a  e' d c } a'8-.) a,-. |
  \tuplet 3/2 { d16( c \sdb1 b  d c b } b'8-.) b,-. |
  \tuplet 3/2 { e16( d \sdb1 c  e d c  d c \sdb1 b  d c b } |
  
  \barNumberCheck 89
  \tuplet 3/2 { c16 d \sdb1 e  f e d } <a c>8-.) <gs b>-. |
  a4 r |
  \bar "||"
  << 
    { \voiceOne c4.^\mf c8( | d4.) d8( | } 
    \new Voice { \voiceFour r8 e,( a4~ | a8 gs b4) | } 
  >>
  \oneVoice e16 a, gs a  d b a b) |
  c8(\prall b16 c  d c b a |
  \tuplet 3/2 { gs16 fs \sdb1 e  b' a gs  d' c \sdb1 d  b c d } |
  << 
    { \voiceOne c4.) c8( | d4.) d8( | } % bar number 97, 2nd measure
    \new Voice { \voiceFour r8 e,( a4~ | a8 gs b4) | } 
  >>
  \oneVoice e16 a, gs a  d b a b |
  c16 e a a,) b8(\prall a16 gs |
  a8-.[)( c-. e-. a-.]) |
  \bar "||"
  e16( c b a  e' c b a |
  f'16 b, a gs  f' b, a gs |
  e'16 c b a  \stemDown d b a gs |
  \stemNeutral c16 e d c  b a gs a) |
  
  \barNumberCheck 105
  gs8.(\prall fs16 e4) |
  e'16( c b a  e' c b a |
  f'16 b, a gs  f' b, a gs |
  e'16 c b a  \stemDown d b a gs |
  \stemNeutral c16 d e a,) b8(\prall a16 gs |
  a4) r |
  \bar "||"
  a16( c) c( e)  e( a) a( c,) |
  b16( d) d( gs)  gs( b) b( d,) |
  
  \barNumberCheck 113
  e16( c') c( e,)  d( b') b( d,) |
  c16( a') a( c,)  b( f') f( a,) |
  \offsetPositions #'(0 . 2) gs16( b e b e,4) |
  a16( c) c( e)  e( a) a( c,) |
  b16( d) d( gs)  gs( b) b( d,) |
  e16( c') c( e,)  d( b') b( d,) |
  c16( e a c,)  b8(\prall a16 gs |
  a4) r |
  \bar "||"
  
  \barNumberCheck 121
  \tupletOn
  \tuplet 3/2 8 { a16( b \sdb1 c)  c( d e) } \tupletOff 
    \tuplet 3/2 { e( d \sdb1 c)  c( b a } |
  \tuplet 3/2 { 
    gs16 a \sdb1 b)  b( c d)  d( c \sdb1 b)  b( a gs |
    a16 b \sdb1 c)  c( b a  b c \sdb1 d)  d( c b |
    c16 d \sdb1 e)  e( d c  b c \sdb1 d  c b a |
    gs16 a \sdb1 b)  b( c d)
  }
  \tag layout { e,4\prallprall } \tag midi { e\prall } |
  \tuplet 3/2 { 
    a16( b \sdb1 c)  c( d e)  e( d \sdb1 c)  c( b a |
    gs16 a \sdb1 b)  b( c d)  d( c \sdb1 b)  b( a gs |
    a16 b \sdb1 c)  c( b a  b c \sdb1 d)  d( c b |
    
    \barNumberCheck 129
    c16 e \sdb1 d  c b a  b d \sdb1 c  b a gs |
  }
  a4) r |
  \bar "||"
  <c e>8-. <a c>-. <gs b>-. <a c>-. |
  <b d>8-. <gs b>-. q-. <b d>-. |
  <a c>8-. <a e'>-. <gs d'>-. <gs f'>-. |
  <a e'>8-. <c e>-. <b d>-. <a c>-. |
  q8( <gs b>16-.) <fs a>-. <gs b>4( |
  <c e>8-.) <a c>-. <gs b>-. <a c>-. |
  
  \barNumberCheck 137
  <b d>8-. <gs b>-. q-. <b d>-. |
  <a c>8-. <c e>-. \tuplet 3/2 { d16( c \sdb1 b)  b( c d } |
  \tuplet 3/2 { e16 a \sdb1 g  f e d } <a c>8-.) <gs b>-. |
  a4 r |
  \bar "||"
  a16(^\aTempo e fs gs  a b c d |
  <c e>4) r |
  d16( d, e fs  gs a b c |
  <b d>4) r |
  
  \barNumberCheck 145
  <c e>4( <a a'>) |
  <b d>4 q |
  c8(\prall b16 c  d c b a |
  gs16 e fs gs  a b c d |
  e16 d c b  a g! f! e) |
  d'16( c b a  gs fs e d) |
  c'16( b a g!  f! e d c) |
  b'16( e ds? e  a, d cs? d |
  
  \barNumberCheck 153
  gs,8-.) a-. b-. c-. |
  d8-. e-. f-. gs-. |
  a16( a, d b  <a c>8-.) <gs b>-. |
  <c, e a>4-> r |
  \bar "|."
}

leftHandUpper = \relative {
  s2 * 2 |
  \voiceThree \offsetPositions #'(-1 . -1) \hideNoteHead c'4( \hideNoteHead d |
  e4 d |
  \hideNoteHead c4) s |
  s4 r16 d( c b |
  \hideNoteHead c4) s |
  s2 |
  
  \barNumberCheck 9
  \offsetPositions #'(-1 . -1) \hideNoteHead c4( \hideNoteHead d |
  e4 d |
  \hideNoteHead c8) s4. |
  s2 * 4 |
  e4 d |
  
  \barNumberCheck 17
  s2 |
  s4 r16 d( c b |
  \hideNoteHead c4) s |
  s2 * 2 |
  e4 d |
  s2 * 2 |
  
  \barNumberCheck 25
  s2 * 5 |
  s4 r16 d-\slurShapeB ( c b |
  \hideNoteHead a16) s4.. |
  s2 |
  
  \barNumberCheck 33
  s2 * 7 |
  <e a>4 s |
  
  \barNumberCheck 41
  s2 * 5 |
  e'4 s |
  s2 * 2 |
  
  \barNumberCheck 49
  s2 * 24 |
  
  \barNumberCheck 73
  s2 * 6 |
  a,4 s |
  s2 |
  
  \barNumberCheck 81
  s2 * 32 |
  
  \barNumberCheck 113
  a4 b8( gs) |
  s2 * 4 |
  a4 b8( gs) |
  a4 s 
}

leftHandLower = \relative {
  <a c>4-.( q-.) |
  <e gs b>-.( q-.) |
  <a c>4_( <b d> |
  \voiceTwo c8 a b gs |
  \oneVoice <a c>4) <d, d'>( |
  <e e'>4) \voiceTwo e( |
  \oneVoice <a c>4-.)( q-.) |
  <e gs b>-.( q-.) |
  
  \barNumberCheck 9
  <a c>4_( <b d> |
  \voiceTwo c8 a b gs |
  \oneVoice <a c>) a,( e'-.)( e,-.) |
  a4^\pocoRit r |
  <a' c>4-.( q-.) |
  <e gs b>-.( q-.) |
  <a c>4( <b d>) |
  \voiceTwo c8-.( a-.) b-.( gs-.) |
  
  \barNumberCheck 17
  \oneVoice <a c>4 <d, d'>4( |
  <e e'>4) \voiceTwo e( |
  \oneVoice <a c>-.)( q-.) |
  <e gs b>-.( q-.) |
  <a c>4( <b d>) |
  \voiceTwo c8-.( a-.) b-.( gs-.) |
  \oneVoice <a c> a,( e'-.)( e,-.) |
  a4^\pocoRit r |
  
  \barNumberCheck 25
  a'16( e' c e  a, e' c e |
  gs,16 e' fs, e'  gs, e' e, e' |
  a,16 e' c e  b e gs, e' |
  a,16 e' fs, e'  gs, e' e, e' |
  <a, c>4) <d, d'>( |
  <e e'>4) \voiceTwo e( |
  \oneVoice a16)( e' c e  a, e' c e |
  gs,16 e' fs, e'  gs, e' e, e' |
  
  \barNumberCheck 33
  a,16 e' c e  b e gs, e' |
  a,16 e' fs, e'  gs, e' e, e' |
  a,8) a,( e'-.)( e,-.) |
  a8-.[( c-. e-. a-.]) |
  <a, e'>4-. <a a'>-. |
  <gs' b>4-. <e gs b>-. |
  % \override Parentheses.font-size = #-1
  <a, e' a>4-. \moveAccidentalA \moveLeftParenA <b d \parenthesize e gs>-. |
  \voiceTwo c8( a) \oneVoice b-. gs-. |
  
  \barNumberCheck 41
  <a e' a>4-. <d a'>-. |
  <e gs b e>4-. r16 d'_( c b |
  <c e>4-.) <a c e>-. |
  <a b d>4-. <gs b d>-. |
  <a c e>4 \moveLeftParenA <b d \parenthesize e> |
  \voiceTwo c8( a) \oneVoice b-. gs-. |
  a8-. a,-. e'-. e,-. |
  a4 r |
  
  \barNumberCheck 49
  <a e' a>4-. q-. |
  <e' gs b>4-. q-. |
  <a, e' a>4-. \moveAccidentalA \moveLeftParenA <b d \parenthesize e gs>-. |
  <c e a>4-. \moveAccidentalA \moveLeftParenA <b d \parenthesize e gs b>-. |
  <a e' a>4-. <d f a>-. |
  <e b'>4-. r16 d'( c b) |
  <a, e' a>4-. q-. |
  <e' gs b>4-. q-. |
  
  \barNumberCheck 57
  <a, e' a>4-. \moveAccidentalA \moveLeftParenA <b d \parenthesize e gs>-. |
  <c e a>4-. \moveAccidentalA \moveLeftParenA <b d \parenthesize e gs b>-. |
  a'8-. a,-. e'-. e,-. |
  a4 r |
  a16( a' gs a  a, a' gs a |
  b,16 a' gs a  b, a' gs a |
  c,16 a' gs a  b, a' gs a |
  a,4) <d a'>-. |
  
  \barNumberCheck 65
  e4-. e'16( d c b) |
  a,16( a' gs a  a, a' gs a |
  b,16 a' gs a  b, a' gs a |
  c,16 a' gs a  b, a' gs a |
  a,8-.) d( e-.) e,-. |
  a8-.[ c-. e-. a-.] |
  a,4-. a'->(~ |
  a4 gs) |
  
  \barNumberCheck 73
  <a, e' a>4-. <b d gs>-. |
  <c e a>4-. <d f a>-. |
  <e b'>4-. e16( d c b |
  a4-.) a'->(~ |
  a4 gs) |
  <a, e' a>4-. <b d gs>-. |
  \voiceTwo c8( d \oneVoice e-.) e,-. |
  a8[( c) e-. a-.] |
  
  \barNumberCheck 81
  a,4 r8 a'-. |
  b8( gs e-.) <d gs>-. |
  c8-.( a'-.) b,-.( gs'-.) |
  <a, e' a>4-. <d a'>-. |
  <e, e'>4-> r |
  <a e' a>4 r8 a'-. |
  b8( gs e-.) <d gs>-. |
  c8-.( a'-.) b,-.( gs'-.) |
  
  \barNumberCheck 89
  a8-. d,( e-.) e,-. |
  a8[( c) e-. a-.] |
  a,4 r8 a( |
  b4) r8 b'( |
  c8 a b gs |
  a4 d, |
  e4) r |
  a,4 r8 a( |
  
  \barNumberCheck 97
  b4) r8 b'( |
  c8 a b gs |
  a8 c, d e |
  a,4) r |
  <a a'>4 r8 q-. |
  <d a'>4 r8 d-. |
  c8-. a'-. b,-. e-. |
  \offsetPositions #'(2 . 1) a,4( d |
  
  \barNumberCheck 105
  e8-.) e,-.  e'16( d c b |
  a4) r8 a-. |
  d4 r8 d-. |
  c8-. a'-. b,-. e-. |
  a,8( c) d( e) |
  a,8[( c) e-. a-.] |
  a,4 r8 a-. |
  <b d gs>4 r8 <b gs'>-. |
  
  \barNumberCheck 113
  \voiceTwo c8( a) b4 |
  \oneVoice <a a'>4 <d a'> |
  e4 e16( d c b |
  a4) r8 a-. |
  <b d gs>4 r8 <b gs'>-. |
  \voiceTwo c8( a) b4 |
  a8( c) \oneVoice d( e) |
  a,8[( c) e-. a-.] |
  
  \barNumberCheck 121
  a,4 r8 a-. |
  b4 r8 b-. |
  c8-. a'-. gs-. e-. |
  a8-. a,-. d-. a-. |
  e'4 e16( d) c-. b-. |
  a4 r8 a-. |
  b4 r8 b-. |
  c8-. a'-. gs-. e-. |
  
  \barNumberCheck 129
  a8-. c,-. d-. e-. |
  a,-.[ c-. e-. a-.] |
  \tupletOff
  \tuplet 3/2 { 
    a16( b \sdb1 c)  c( d e)  e( d \sdb1 c)  c( b a |
    gs16 a \sdb1 b)  b( c d)  d( c \sdb1 b)  b( a gs |
    a16 b \sdb1 c)  c( b a  b c \sdb1 d)  d( c b |
    c16 b \sdb1 a)  a-\slurShapeE ( b c  d c \sdb1 d  b c d |
  }
  e8 e,)  e'16-\slurShapeF ( d c b |
  \tuplet 3/2 { 
    a16)( b \sdb1 c)  c( d e)  e( d \sdb1 c)  c( b a |
    
    \barNumberCheck 137
    gs16 a \sdb1 b)  b( c d)  d( c \sdb1 b)  b( a gs |
    a16 b \sdb1 c)  c( b a  b c \sdb1 d)  d( c b |
  }
  c8-.) d-. e-. e,-. |
  a8[(^\pocoRit e) c-. a-.] |
  <a a'>4 r |
  a16( b c d  e fs gs a |
  b,4) r |
  b16( c d e  fs gs a b) |
  
  \barNumberCheck 145
  c,16( c' b c  c, c' b a |
  b,16 b' a b  b, b' a gs |
  a4-.) d,( |
  e4. d8) |
  c16( d e f!  g! a b c) |
  b,16( c d e  fs gs a b) |
  a,16( b c d  e fs gs a) |
  g,!16( g'! fs? g)  f,!( f'! e f) |
  
  \barNumberCheck 153
  e,16( e' fs, fs'  gs, gs' a, a' |
  b,16 b' c, c'  d, d' c b |
  c8 d e-.) e,-. |
  <a, e' a>4-> r |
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
  \override TextScript.Y-offset = -0.5
  \override DynamicTextSpanner.style = #'none
  s2\p |
  s2 |
  s2\cresc |
  s2 |
  s2\mf |
  s4 s8.-\tweak Y-offset 1 \> s16\! |
  s2\p |
  s2 |
  
  \barNumberCheck 9
  s2\cresc |
  s2 |
  s2\mf |
  \rotateHairpinA s4.\> s8\! |
  s2\pp |
  s2 |
  s4..\< s16\! |
  s4..\> s16\! |
  
  \barNumberCheck 17
  s4\p\< s8.\> s16\! |
  s4-\tweak Y-offset 1 \< s8.-\tweak Y-offset 1 \> s16\! |
  s2\pp |
  s2 |
  s4..\< s16\! |
  s4..\> s16\! |
  s2 |
  \rotateHairpinA s4.\> s8\! |
  
  \barNumberCheck 25
  s2\p |
  s2 |
  s2\cresc |
  s2 |
  s2-\tweak Y-offset -2 \mf |
  s4 s\> |
  s2\p |
  s2 |
  
  \barNumberCheck 33
  s2\cresc |
  s2 |
  s2\mf |
  s4.\> s8\! |
  s2\f |
  s2 * 3 |
  
  \barNumberCheck 41
  s2 |
  s4 s8.\> s16\! |
  s2\p |
  s2 * 5 |
  
  \barNumberCheck 49
  s2\p |
  s2 |
  s2\cresc |
  s2 |
  s2\f |
  s4 s8.\> s16\! |
  s2\p |
  s2 |
  
  \barNumberCheck 57
  s2\cresc |
  s2 |
  s2\f |
  s4.\> s8\! |
  s2\p |
  s2 |
  s2\cresc |
  s2 |
  
  \barNumberCheck 65
  s2 |
  s2\f |
  s2 * 3 |
  s4.\> s8\! |
  s2\p |
  s2 |
  
  \barNumberCheck 73
  s2\mf |
  s2 |
  s4 s8.\> s16\! |
  s2\p |
  s2 |
  s2\mf |
  s2 |
  s4.\> s8\! |
  
  \barNumberCheck 81
  s4\p\< s8\> s\! |
  s4\< s8\> s\! |
  s2\cresc |
  s2\mf |
  s2\cresc |
  s2\f |
  s2 |
  s2\p |
  
  \barNumberCheck 89
  s8\< s\> s4\! |
  s2 |
  s8 s4.\p |
  s2 |
  s4\p s8.\< s16\! |
  s4 s8.\> s16\! |
  s4\< s8..\> s32\! |
  s2 |
  
  \barNumberCheck 97
  s2 * 2 |
  s8.\< s16\! s4 |
  s4.\> s8\! |
  s2\p |
  s2 * 3 |
  
  \barNumberCheck 105
  s2 * 6 |
  s2\mf |
  s2 |
  
  \barNumberCheck 113
  s2 * 3 |
  s2\p |
  s2\cresc |
  s2\mf |
  s2 |
  s4.\> s8\! |
  
  \barNumberCheck 121
  s4\p\< s8..\> s32\! |
  s4\< s8..\> s32\! |
  s2\cresc |
  s2 |
  s4\f s8.\> s16\! |
  s4\p\< s8..\> s32\! |
  s4\< s8..\> s32\! |
  s2\cresc |
  
  \barNumberCheck 129
  s2 |
  s4.\f\> s8\! |
  s4\p\< s8..\> s32\! |
  s4\< s8..\> s32\! |
  s2\cresc |
  s2 |
  s4\f s8.\> s16\! |
  s4\p\< s8..\> s32\! |
  
  \barNumberCheck 137
  s4\< s8..\> s32\! |
  s2\cresc |
  s2\f |
  s4.\> s8\! |
  s2\p |
  s2 * 3 |
  
  \barNumberCheck 145
  s2 |
  s4 s8.\< s16\! |
  s2\mf |
  s4..\> s16\! |
  s2\p\cresc |
  s2 * 3 |
  
  \barNumberCheck 153
  s2\f |
  s4..\< s16\! |
  \tag layout { s2-\tweak X-offset -0.25 \ffStentando } \tag midi { s2\fff } |
  s2 |
}

pedal = {
  s2 * 8 |
  
  \barNumberCheck 9
  s2 * 4 |
  s2\sustainOn |
  \tag layout { s2\sustainOn } \tag midi { s2\sustainOff\sustainOn } |
  s2\sustainOff
  s2 |
  
  \barNumberCheck 17
  s2 * 2 |
  s2\sustainOn |
  \tag layout { s2\sustainOn } \tag midi { s2\sustainOff\sustainOn } |
  s2\sustainOff
}

tempi = {
  \tempo "Moderato" 4 = 92
  s2 * 8 |
  
  \barNumberCheck 9
  s2 * 3 |
  \set Score.tempoHideNote = ##t
  \tempo 4 = 84 s4 \tempo 4 = 76 s |
  \tempo 4 = 92 s2 |
  s2 * 3 |
  
  \barNumberCheck 17
  s2 * 7 |
  \tempo 4 = 84 s4 \tempo 4 = 76 s |
  
  \barNumberCheck 25
  \tempo 4 = 92 s2 |
  s2 * 7 |
  
  \barNumberCheck 33
  s2 * 3 |
  \tempo 4 = 84 s4 \tempo 4 = 76 s |
  \tempo 4 = 92 s2 |
  s2 * 3 |
  
  \barNumberCheck 41
  s2 * 96 |
  
  \barNumberCheck 137
  s2 * 3 |
  \tempo 4 = 84 s4 \tempo 4 = 76 s |
  \tempo 4 = 92 s2 |
  s2 * 3 |
  
  \barNumberCheck 145
  s2 * 8 |
  
  \barNumberCheck 153
  s2 * 2 |
  \tempo 4 = 80 s4 \tempo 4 = 69 s |
  \tempo 4 = 60 s2 |
}

forceBreaks = {
  % page 1
  s2 * 6 \break
  s2 * 7 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \pageBreak
  
  % page 2
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \pageBreak
  
  % page 3
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 6 \break
  s2 * 6 \pageBreak
  
  % page 4
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 6 \break
  s2 * 5 \pageBreak
  
  % page 5
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 4 \break
  s2 * 5 \pageBreak
  
  % page 6
  s2 * 4 \break
  s2 * 5 \break
  s2 * 6 \break
  s2 * 5 \break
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
    \new Dynamics \pedal
    \new Dynamics \tempi
    \new Devnull \forceBreaks
  >>
  \layout {}
}

\include "articulate.ly"

\score {
  \keepWithTag midi
  \articulate <<
    \new Staff = "upper" << \rightHand \dynamics \pedal \tempi >>
    \new Staff = "lower" << \leftHand \dynamics \pedal \tempi >>
  >>
  \midi {}
}
