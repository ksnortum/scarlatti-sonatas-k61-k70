%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in G major"
  opus = "K.63"
  source = "https://s9.imslp.org/files/imglnks/usimg/a/a0/IMSLP626852-PMLP333777-Sonata_K._63_(as_L._84).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . 0) (0 . -1.5) (2 . -1.75)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 2) (0.5 . 1) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . 0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 2) (0 . 2) (0 . 2) (0 . 2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . 1) (0 . 1) (0 . 2.5) (0 . 2.5))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 2) (0 . -1) (0 . -1) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 2/4
  \key g \major
}

rightHandUpper = \relative { 
  \mark "Capriccio"
  \repeat volta 2 {
    g''4-> fs-> |
    g8->( fs16 g  g,8-.) e'-. |
    d8[( g) d(\prall c]) |
    \stemDown b8(\prall a16 b  g8) e'-. |
    d8[( g) d(\prall c]) |
    b8(\prall a16 b  g8) b'-. |
    a8( a,) g-. g'-. |
    fs8(\prall e16 fs  d8-.) g-. |
    
    \barNumberCheck 9
    fs8( d)  e(\prall d16 cs |
    d8 cs16 d  a16) a'-\slurShapeB ( gs a |
    a,16 g'! fs g  a, fs' e fs |
    a,16 e' d e  a,) a'( gs a |
    a,16 g'! fs g  a, fs' e fs |
    a,16 e' d e  a,4) |
    r8 e'[( a-.) d,-.] |
    cs8-. d-. e4 |
    
    \barNumberCheck 17
    r8 e[( a-.) d,-.] |
    a8-. g'-.  fs16( d g e |
    a16 d, g e  fs d e cs |
    d8-.) a-. fs-. fs'-. |
    e8-. cs-. g-. g'-. |
    fs8-. d-. a-. a'-. |
    b,8[( b'-.) g-. e-.] |
    cs8(\prall b16 cs  a8-.) a'-. |
    
    \barNumberCheck 25
    bf16( d, cs d  fs8-.) g-. |
    a16( d, cs d  e8-.) f-. |
    g16( d cs d  e8-.) g-. |
    f16( a, gs a  d8-.) f-. |
    ef16( g, fs! g  ef'8-.) d |
    \voiceOne g8[( a) fs-. e-.] |
    \voiceFour fs4^> e^> |
    \override Parentheses.font-size = #-1
    \oneVoice <\parenthesize fs, d'>4-> r |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    d'4-> cs-> |
    d8( cs16 d  d,8-.) b'-. |
    a4-> g-> |
    fs8(\prall e16 fs  d8-.) b'-. |
    a4-> g-> |
    fs8(\prall e16 fs  d8) d'->-\slurShapeD ^(^~ |
    \voiceOne <b d>8 <a c>4 <gs b>8) |
    \oneVoice c8(\prall b16 c  a8) f'-. |
    
    \barNumberCheck 41
    e4-> d-> |
    \oneVoice c8(\prall b16 c  a8) f'-. |
    e4-> d-> |
    c16-\slurShapeF ( e d e  c e b e |
    a,16 e' d e  a, e' g, e' |
    fs,!16 a g a  fs a e a |
    d,16 a' g a  d, a' c, a' |
    b,8-.[) d-. g-. b-.] |
    
    \barNumberCheck 49
    c,8-.[ fs-. a-. c-.] |
    d,8-.[ g-. b-. d-.] |
    e,8-.[ a-. c-. e-.] |
    fs,8(\prall e16 fs  d8-.) d'-. |
    \stemDown ef16( g, fs g  bf8-.) c-. |
    d16( g, fs g  a8-.) bf-. |
    c16( g fs g  a8-.) c-. |
    \stemNeutral bf16( d, cs d  g8-.) bf-. |
    
    \barNumberCheck 57
    af16-\slurShapeA ( ef d ef) \voiceOne c'4(~ |
    c8[ d) b!-. a-.] |
    \oneVoice <\parenthesize d, g b>4-> <\parenthesize c fs a>-> |
    <\parenthesize b g'>4-> r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2 * 24 |
    
    \barNumberCheck 25
    s2 * 5 |
    cs''4 d |
    \override Parentheses.font-size = #2
    \voiceFour \parenthesize <a d>4 \parenthesize <g cs> |
    s2 |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    s2 * 6 |
    d2 |
    s2 |
    
    \barNumberCheck 41
    s2 * 16 |
    
    \barNumberCheck 57
    s4 af'8-. g-. |
    fs4-> g |
    s2 * 2 |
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
    s2 * 2 |
    \voiceThree d'4 c |
    s2 |
    d4 c |
    s2 |
    r8 d4( cs8) |
    s2 |
    
    \barNumberCheck 9
    s2 * 24 |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    s2 * 2 |
    a4 g |
    s2 |
    a4 g |
    s2 * 3 |
    
    \barNumberCheck 41
    e'4 d |
    s2 |
    e4 d |
    s2 * 5 |
    
    \barNumberCheck 49
    s2 * 8 |
    
    \barNumberCheck 57
    s2 * 4 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    \stemDown <g, b g'>4 <a c fs> |
    <b d g>4 r8 <c' e>-. |
    \voiceTwo b8[( g) a( d,]) |
    \oneVoice <g b>4 r8 <c e>-. |
    \voiceTwo b8[( g) a( d,]) |
    \oneVoice <g b>4 r8 g-. |
    \voiceTwo fs4( e) |
    \oneVoice <d d'>4 r8 b'-. |
    
    \barNumberCheck 9
    \stemDown a8( a,) g-. g'-. |
    fs4 r8 <fs a>-. |
    <cs e a>4 <d fs a> |
    <a e' a>4 r8 <fs' a>-. |
    <cs e a>4 <d fs a> |
    <a e' a>4 r16 a'( gs a |
    a,16 g'! fs g  a, fs' e fs |
    a,16 e' d e  a,) a'-\slurShapeC ( gs a |
    
    \barNumberCheck 17
    a,16 g'! fs g  a, fs' e fs |
    a,16 e' d cs  d8-.) e-. |
    fs8-. g-. a-. a,-. |
    d8[-. fs-. a-. d-.] |
    e,8[-. g-. cs-. e-.] |
    fs,8[-. a-. d-. fs-.] |
    \stemNeutral g,4 g, |
    a4 r8 fs'-. |
    
    \barNumberCheck 25
    g4 r8 g'-. |
    f4 r8 f,-. |
    e4 r8 e'-. |
    d4 r8 d,-. |
    g4 r8 \stemDown <g, g'>-. |
    <a a'>8[( <cs cs'>) <d d'>-. <g, g'>-.] |
    <a a'>4-> q-> |
    \stemNeutral <d, d'>4-> r |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    <d' fs>4-> <e g>-> |
    <fs a>4-> r8 <g b>-. |
    \voiceTwo fs8[( d) e( a,]) |
    \oneVoice <d fs>4-> r8 <g b>-. |
    \voiceTwo fs8[( d) e( a,]) |
    \oneVoice <d fs>4-> r16 d'-\slurShapeE ( cs d |
    e,4 e, |
    a4) r8 <d' f>-. |
    
    \barNumberCheck 41
    \voiceTwo c8[( a) b( e,]) |
    \oneVoice <a c>4-> r8 <d f>-. |
    \voiceTwo c8[( a) b( e,]) |
    \oneVoice <a c>4-> r8 <b d>-. |
    <c e>4 r8 <c, e>-. |
    <d fs!>4 r8 <e g>-. |
    <fs a>4 r8 d-. |
    \stemDown g8-.[ d-. b-. g-.] |
    
    \barNumberCheck 49
    a'8-.[ fs-. c-. a-.] |
    b'8-.[ g-. d-. b-.] |
    c'8-.[ a-. e-. c-.] |
    d4-> r8 d'8-. |
    \stemNeutral c4 r8 c,8-. |
    bf4 r8 bf'-. |
    a4 r8 a,-. |
    g4 r8 \stemDown <g g'>-. |
    
    \barNumberCheck 57
    <c c'>4 r8 q-. |
    d8[( fs-.) g-. c,-.] |
    \stemNeutral d4-> d,-> |
    g4-> r |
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
  \override TextScript.Y-offset = -0.5
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s2\f |
    s2 * 2 |
    s4. s8-\tweak Y-offset 1 \p |
    s2 |
    s4. s8\f |
    s2 |
    s4. s8-\tweak Y-offset 0 \p |
    
    \barNumberCheck 9
    s2 |
    s4\mf\> s16 s8.\p |
    s2 |
    s4\f s16 s8.\p |
    s2 |
    s4\f s16 s8.\p |
    s8 \tag layout { s-\tweak Y-offset 1 \sf-\tweak Y-offset 1 \> }
      \tag midi { s\f\> } s4\! |
    s2 |
    
    \barNumberCheck 17
    s8 \tag layout { s-\tweak Y-offset 1 \sf-\tweak Y-offset 1 \> }
      \tag midi { s\f\> } s4\! |
    s4 s\cresc |
    s2 |
    s8\f s4.\p |
    s2\cresc |
    s2 |
    s2\f |
    s4. s8\p |
    
    \barNumberCheck 25
    s2 |
    s2-\tweak Y-offset 1 \cresc |
    s2 * 3 |
    s2\f |
    s2-\tweak Y-offset -1 ^\pesante |
    s2 |
  }
  \barNumberCheck 33
  \repeat volta 2 {
    s2\f |
    s2 * 2 |
    s4. s8\p |
    s2 |
    s4. s8-\tweak Y-offset 0.5 \f |
    s2\p |
    s4. s8-\tweak Y-offset 1 \f |
    
    \barNumberCheck 41
    s2 |
    s4. s8-\tweak Y-offset 1 \p |
    s2 |
    s2\cresc |
    s2 * 3 |
    s8\f s4.\p |
    
    \barNumberCheck 49
    s2\cresc |
    s2 * 2 |
    s4. s8\p |
    s2 |
    s2-\tweak Y-offset -1 \cresc |
    s2 * 2 |
    
    \barNumberCheck 57
    s2\f |
    s2 |
    s2-\tweak Y-offset -1 ^\pesante |
    s2 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 132
    s2 * 24 |
    
    \barNumberCheck 25
    s2 * 6 |
    \set Score.tempoHideNote = ##t
    \tempo 4 = 120 s4 \tempo 4 = 112 s |
    \tempo 4 = 104 s2 |
  }
  \repeat volta 2 {
    \barNumberCheck 33
    \tempo 4 = 132
    s2 * 24 |
    
    \barNumberCheck 57
    s2 * 2 |
    \tag layout { s2 * 2 | }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 120 s4 \tempo 4 = 112 s |
          \tempo 4 = 104 s2 |
        }
        {
          \tempo 4 = 116 s4 \tempo 4 = 104 s |
          \tempo 4 = 60 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2 * 6 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 6 \pageBreak
  
  % page 2
  s2 * 6 \break
  s2 * 6 \break
  s2 * 5 \break
  s2 * 5 \break
}

\score {
  \keepWithTag layout  
  \new PianoStaff \with {
    \override StaffGrouper.staff-staff-spacing = 
      #'((basic-distance . 10)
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
