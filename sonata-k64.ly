%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in D minor4"
  opus = "K.64"
  source = "https://vmirror.imslp.org/files/imglnks/usimg/c/c1/IMSLP626851-PMLP333788-Sonata_K._64_(as_L._58).pdf"
}

global = {
  \time 2/4
  \key d \minor
}

rightHandUpper = \relative { 
  \mark "Gavotta"
  \repeat volta 2 {
    <a' d f>4-> e'8( d16 cs |
    d8-.) a8-. \voiceOne bf4->(~ |
    bf8 g16 f  g8 a |
    f8 e16 f \oneVoice d4) |
    <a' d f>4-> e'8( d16 cs |
    d8-.) gs( a) a,-. |
    c8(\prall b16 a  b8-.) gs-. |
    a8-.[ e-. f(\prall e]) |
    
    \barNumberCheck 9
    <gs b>8-.[ e-. f(\prall ^\trillNatural e]) |
    <a c>8-.[ e-. f(\prall e]) |
    <b' d>8-.[ e,-. f(\prall e]) |
    \stemDown <c' e>8-. e,-.  e'( d16 c) |
    b8(\prall a16 b  e,8-.) gs'->( |
    a8-.) a,-.  e'( d16 c) |
    b8(\prall a16 b  \stemNeutral e,8-.) gs-. |
    a4-> r |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    c4-> c-> |
    c8->( d16 c  f8-.) c-. |
    c8->( d16 c  f8-.) c-. |
    c8->( d16 c  f8-.) c-. |
    d8[(\prall c-.) bf-. a-.] |
    g8-.[ f-. e-. d-.] |
    \override Parentheses.font-size = #-1
    <\parenthesize c c'>8-.[ bf'-. a-. g-.] |
    f8-. f'-.  g( f16 e |
    
    \barNumberCheck 25
    <f, \parenthesize f'>8-.) g-.\noBeam \voiceOne a4->~ |
    a8 bf16( c  bf8 a |
    bf8-.) fs-. g4->~ |
    g8 a16( bf  a8 g |
    f8-.) a-. d4->~ |
    d8 e16( f  e8 d |
    \oneVoice <a cs e>8-.[) a-. bf(\prall ^\trillNatural a]) |
    <cs e>8-.[ a-. bf(\prall ^\trillNatural a]) |
    
    \barNumberCheck 33
    <d f>8-.[ a-. bf(\prall a]) |
    <e' g>8-.[ a,-. bf(\prall a]) |
    <f' a>8-.[ a,( bf'-.) a-.] |
    <bf, g'>8[( <a f'>) <g e'>-. <f d'>-.] |
    \voiceOne d'8( cs) d( g,) |
    \oneVoice <d f a d>4-> <e g a cs>-> |
    \voiceOne d'8[( a) bf(\prall a]) |
    \oneVoice <cs e>8-.[ a-. bf(\prall ^\trillNatural a]) |
    
    \barNumberCheck 41
    <d f>8-.[ a-. bf(\prall a]) |
    <e' g>8-.[ a,-. bf(\prall a]) |
    <f' a>8-. a,-.  bf'16( d, a' c, |
    g'16 bf, f' a,  e' g, d' f,) |
    \voiceOne d'8( cs) d( g,) |
    \oneVoice <d f a d>4-> <e g a cs>-> |
    <d f a d>4-> r |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s2 |
    s4 \voiceFour r8 d'-. |
    d4( cs |
    d4) s |
    s2 * 4 |
    
    \barNumberCheck 9
    s2 * 8 |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    s2 * 8 |
    
    \barNumberCheck 25
    s4 r8 e-. |
    <a, d>4-> s |
    s4 r8 d-. |
    \override Parentheses.font-size = #-1
    cs4 \parenthesize cs |
    s4 r8 d-. |
    g2 |
    s2 * 2 |
    
    \barNumberCheck 33
    s2 * 4 |
    d4-> d-> |
    s2 |
    f4 s |
    s2 |
    
    \barNumberCheck 41
    s2 * 4 |
    d4-> d-> |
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

leftHand = \relative {
  \global
  \clef bass
  \repeat volta 2 {
    <d a' d>4-> <a e' a>-> |
    <d f a>4-> r8 <g, d' g>8-. |
    <a d a'>4-> <a e' g>-> |
    <d f a>4.-> <e g>8-. |
    <d f a>4-> <a e' a>-> |
    <f' a d>4-> r8 q |
    <e a c>4-> <e b' d>-. |
    <a, e' a>4-> r8 q-. |
    
    \barNumberCheck 9
    <gs e' b'>4->\arpeggio r8 q-.\arpeggio |
    <a e' a>4-> r8 q-. |
    <b d e gs>4-> r8 q-. |
    <c e a>4-> r8 q-. |
    <d a' b>4-> <e gs b>-> |
    <f a>4-> r8 <c e a>8-. |
    <d a' b>4-> <e gs b>-> |
    <a, e' a>4->  a'16( g! f e) |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    <f, f'>4-> <e' g c>-> |
    <f a c>4-> r8 <e g c>-. |
    <f a c>4-> r8 <e g c>-. |
    \offsetPositions #'(0 . 2) f4->( f,8-.) a'-.\noBeam |
    bf8[( a-.) g-. f-.] |
    e8-.[ d-. c-. bf-.] |
    a8-.[ g-. f-. e-.] |
    d4-> c-> |
    
    \barNumberCheck 25
    f4-> r |
    <fs d' fs>4-> <d d'>-> |
    <g bf d g>4-> r8 q-. |
    <a e' g a>4-> q-> |
    <d f a>4-> r8 q-. |
    <bf d g>4-> q-> |
    <a cs e g a>4-> r8 q-> |
    <cs e g a>4-> r8 q-> |
    
    \barNumberCheck 33
    <d f a>4-> r8 q-. |
    <e g a cs>4-> r8 q-. |
    <f a d>4-> r8 q-. |
    <g bf d>4-> r8 <g, d' g>8-. |
    <a d a'>4-> << { <d g>4-> } \\ { bf8( g) } >> |
    <a d a'>4-> <a e' g a>-> |
    <d f a>4-> r8 q-. |
    <cs e g a>4-> r8 q-> |
    
    \barNumberCheck 41
    <d f a>4-> r8 q-. |
    <e g a cs>4-> r8 q-. |
    <f a d>4-> r8 q-. |
    <g bf d>4-> r8 <g, d' g>8-. |
    <a d a'>4-> << { <d g>4-> } \\ { bf8( g) } >> |
    <a d a'>4-> <a e' g a>-> |
    <d f a>4-> r |
  }
}

dynamics = {
  \repeat volta 2 {
    s2\f |
    s2 * 7 |
    
    \barNumberCheck 9
    s2 * 8 |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    s2 * 4 |
    s4\> s\p |
    s4.\< s8\! |
    s2\f |
    s2 |
    
    \barNumberCheck 25
    s2 * 16 |
    
    \barNumberCheck 41
    s2 * 7 |
  }
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4 = 108
    s2 * 16 |
  }
  \repeat volta 2 {
    \barNumberCheck 17
    \set Score.tempoHideNote = ##t
    \tempo 4 = 108
    s2 * 24 |
    
    \barNumberCheck 41
    s2 * 5 |
    \tag layout { s2 * 2 }
    \tag midi {
      \alternative {
        {
          \tempo 4 = 100 s4 \tempo 4 = 92 s |
          \tempo 4 = 84 s2 |
        }
        {
          \tempo 4 = 96 s4 \tempo 4 = 84 s |
          \tempo 4 = 60 s2 |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \break
  s2 * 5 \pageBreak
  
  %page 2
  s2 * 4 \break
  s2 * 4 \break
  s2 * 4 \break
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
