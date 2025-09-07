%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in F minor"
  opus = "K.69"
  source = "https://ks15.imslp.org/files/imglnks/usimg/6/6f/IMSLP626858-PMLP333847-Sonata_K._69_(as_L._382).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'(
                        ((-0.5 . -2) (-0.5 . -2) (0 . -2) (0 . -2))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeB = \shape #'(
                        ((0 . 1.5) (0 . 1.5) (0 . 1.5) (0 . 1.5))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'((-1 . -2) (-1 . -2) (0 . -2) (0 . -2)) \etc
slurShapeD = \shape #'(
                        ((-1 . -2.5) (-1 . -0.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . -2) (0 . -1.5) (0 . 0) (0 . 0))
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeF = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0 . -1) (0 . -0.5) (0 . 0) (0 . 0))
                      ) \etc
slurShapeG = \shape #'((0 . 0) (0 . 0) (1 . 0) (1 . 0)) \etc
slurShapeH = \shape #'((0 . 3) (-1 . -1) (4 . 4.5) (0.5 . -9)) \etc

moveRestA = \once \override Rest.X-offset = 0.5

%
% Music
%

global = {
  \time 3/4
  \key f \minor
}

rightHandUpper = \relative { 
  \partial 8 r16 f'( |
  \repeat volta 2 {
    f8 g af4. bf8 |
    c4 g4. \voiceOne f8 |
    bf4 af8 bf c4~ |
    c8 bf c4 df4~ |
    df8 c ef4) af4( |
    g4. f8 ef4 |
    df4. c8 bf4 |
    af4. g8 f4~ |
    
    \barNumberCheck 9
    f8 ef4 df8 c bf |
    c8 df \hideNoteHead ef4) af(~ |
    af8 g c4) f-\slurShapeB (~ |
    f8 ef g4) c4(~ |
    c8 a bf4.) g8( |
    af4. g8 f4 |
    ef4. d8 c4 |
    \oneVoice b8) d( b g af ef' |
    
    \barNumberCheck 17
    f8 d b g af ef' |
    f8 d b g af ef' |
    f8 d b g) g'( e |
    c' af f c bf e) |
    c'( af f c bf e) |
    \voiceOne c'4.( bf8 af4~ |
    af8 g f4. ef8~ |
    ef8 d c b c4~ |
    
    \barNumberCheck 25
    c4. d8 b4 |
    c4) s2 |
    s2. |
    \oneVoice c,8( e g bf!df! e |
    g8 e c bf g e) |
  }
  \repeat volta 2 {
    \oneVoice \offsetPositions #'(0 . -1) a8( bf c4. bf8 |
    a8 bf c4.) bf8( |
    <a c>8 <bf df> \voiceOne ef4. df8 |
    
    \barNumberCheck 33
    \oneVoice <a c>8 <bf df> <c ef>4) <bf df>8( c |
    \voiceOne bf8 c df4. c8 |
    \oneVoice bf8 c df4.) c8( |
    \voiceOne f8 g af4. g8 |
    c4.) bf8( af4~ |
    af8 g f4. ef8 |
    df4. c8 bf4 |
    af8) \oneVoice c( bf af g f |
    
    \barNumberCheck 41
    c'8 g e c df) bf'( |
    c8 g e c df) bf'( |
    c8 g e c) c'-\slurShapeF ( a |
    f' df bf f ef) a^( |
    f' df bf f ef a |
    \voiceOne f'4. ef8 df4~ |
    df8 c bf af g f) |
    \oneVoice c''8( g e c df) bf'( |
    
    \barNumberCheck 49
    c8 g e c df) bf'( |
    c8 g e c) c'( a |
    bf8[ f df bf]) c'( bf16 a |
    bf8[ f df bf]) c'( bf16 a |
    \voiceOne bf4.) af!8( g4~ |
    g8 f4 e8 f4~ |
    f4 e f~ |
    f8 df c2) |
    
    \barNumberCheck 57
    f,8( g af bf c f |
    \oneVoice df bf af g' g, e' |
    f8) df( bf g e bf' |
    c8 af f df bf e |
    \voiceOne f2)~ f8 e( |
    f2)~ f8 e-\slurShapeH ( |
    f8 c af f
    << 
      { \staffDown \hideNoteHead f,4) | } 
      \new Voice { \oneVoice \moveRestA r4 | } 
    >>
  }
}

rightHandLower = \relative {
  \partial 8 s8 |
  \repeat volta 2 {
    s2. |
    s2 s8 \voiceFour \hideNoteHead \offsetPositions #'(2 . 0) f'(~ |
    f8 e f4.) g8( |
    f4. af4 g8 |
    % second beat, bf is a quarter note in the source
    af4. bf8) r df-\slurShapeA (~ |
    df8 c bf4. af8~ |
    af8 g f4. ef8~ |
    ef8 df c4. bf8 |
    
    \barNumberCheck 9
    af4 g2) |
    s4 ef'4. d8( |
    ef4.) f4( b8 |
    c4.) d4( f8 |
    g4.) d8-\slurShapeC ( e4) |
    r8 b( c4.) \offsetPositions #'(-2 . -2) bf8(~ |
    bf8 af g4. f8) |
    s2. |
    
    \barNumberCheck 17
    s2. * 5 |
    r8 f'( ef!4. d8 |
    c4. bf8 af4 |
    g2~ g8 f |
    
    \barNumberCheck 25
    g8 af ef4 d4)~ |
    d8^( c f af g ef |
    \oneVoice af8 f ef d' d, b') |
    s2. * 2 |
  }
  \repeat volta 2 {
    s2. * 2 |
    s4 \voiceFour c bf |
    
    \barNumberCheck 33
    s2. |
    g2~ g8 af |
    s2. |
    f'4.( ef8 df4) |
    r8 f( e4. df8 |
    c4. bf8 a4) |
    r8 g8( f4. e8 |
    f4) s2 |
    
    \barNumberCheck 41
    s2. * 5 |
    r8 bf( a4. g8 |
    f4) s2 |
    s2. |
    
    \barNumberCheck 49
    s2. * 4 |
    r8 f'( ef4. df8 |
    c4 bf4. df8)~ |
    df8 df( c bf af g |
    f4.) g8( af ef! |
    
    \barNumberCheck 57
    f2.) |
    s2. * 3 |
    r8 c( af f g[) <g bf c>] |
    r8 c( af f g[) <g bf c>] |
    s2. |
  }
}

rightHand = {
  \global
  \mergeDifferentlyDottedOn
  <<
    \new Voice \rightHandUpper
    \new Voice \rightHandLower
  >>
}

leftHandUpper = \relative {
  \partial 8 s8
  \repeat volta 2 {
    f4.( ef'8 df4~ |
    \voiceThree df8 e) r \oneVoice <bf df>( <af c>4 |
    <g bf>4 \voiceThree c4.) ef!8( |
    \oneVoice df4 c <bf df> |
    \override Parentheses.font-size = #-1
    \voiceThree \parenthesize ef2) s4 |
    s2. * 3 |
    
    \barNumberCheck 9
    s2. * 4 |
    r4 g2-- |
    s2 r8 f( |
    \oneVoice <c ef>4. <bf d>8 <af c>4 |
    <g d'>2) s4 |
    
    \barNumberCheck 17
    s2. * 5 |
    \voiceThree <c f>2. |
    s2. |
    d2( c4) |
    
    \barNumberCheck 25
    c4 s2 |
    s2. * 4 |
  }
  \repeat volta 2 {
    f4. ef8( f4 |
    ef4.) f8( gf4 |
    <ef f>4.) f8( <ef gf>4 |
    
    \barNumberCheck 33
    <ef f>4.) f4 f8( |
    ef4.) ef4 ef8~ |
    <bf ef>4. ef4 ef8( |
    f2) df4( |
    \hideNoteHead f4) s2 |
    s2. * 3 |
    
    \barNumberCheck 41
    s2. * 8 |
    
    \barNumberCheck 49
    s2. * 6 |
    <bf, c>4~ c s |
    <f, bf>2 c'4 |
    
    \barNumberCheck 57
    s2. * 7 |
  }
}

leftHandLower = \relative {
  \partial 8 r8 |
  \repeat volta 2 {
    s2 \voiceTwo \hideNoteHead df'4( |
    c4.) s8 s4 |
    s4 f, r |
    s2. |
    af4.( g8 <f f'>4)^( |
    \oneVoice ef'4. df8 c4 |
    bf4. af8 g4 |
    f4. ef8 df4 |
    
    \barNumberCheck 9
    c4 bf ef |
    af4.) g8( <f af>4 |
    <ef bf'>4 <af c> <g d'> |
    <c ef>4. <bf d>8 <af c>4 |
    \voiceTwo g2) \offsetPositions #'(-2 . -2) c4( |
    f4. ef8 d4 |
    \hideNoteHead c4.) s8 s4 |
    s2 \oneVoice \slurDown <c ef>4( |
    
    \barNumberCheck 17
    <b d f>4.) q8-\slurShapeD ( <c ef f>4 |
    <b d f>2) <c ef f>4( |
    <b d f>2) <g bf c e>4( |
    <af c f>2) <g c e>4( |
    <af c f>2) <g c e>4( |
    \voiceTwo af4. g8 f4) |
    ef'4.( d8 c4 |
    b4 g af) |
    
    \barNumberCheck 25
    ef8( f \oneVoice g4 g, |
    af4) r8 f'_( ef c |
    f8 d g4 g, |
    c4) r r |
    R2. |
  }
  \repeat volta 2 {
    \voiceTwo <f c'>4. ef'8 df4 |
    c2 <bf ef>4 |
    a2 bf4 |
    
    \barNumberCheck 33
    a2 \offsetPositions #'(0 . -2) bf8( af |
    g2 af4 |
    g2) af4-\slurShapeE ( |
    df4. c8 bf4 |
    \oneVoice <af c f>4) <g bf c e> <f c' f> |
    ef'!4( <df f> <c ef> |
    <bf df>4.) <af c>8( <g bf c>4) |
    <f c'>4( <bf df>) r |
    
    \barNumberCheck 41
    <c, g' c>4. c8( f4 |
    \tag layout { e4.)\prallprall } \tag midi { e4.)\prall } e8( f4 |
    \tag layout { e4.)\prallprall } \tag midi { e4.)\prall } e8( <ef f a>4 |
    <df f bf>4.) q8( <c ef f a>4 |
    <df f bf>4.) q8( <c ef f a>4 |
    <df bf'>4 <c c'>) <bf' df>4( |
    <af! c>4 df bf |
    <c, c'>4.) c'8( f4 |
    
    \barNumberCheck 49
    \tag layout { e4.)\prallprall } \tag midi { e4.)\prall } e8( f4 |
    \tag layout { e4.)\prallprall } \tag midi { e4.)\prall } \clef treble
      e8( <ef f a>4 |
    <df f bf>2) <c ef f a>4( |
    <df f bf>2) <c ef f a>4( |
    <df f bf>4) \clef bass <c ef>( <bf df> |
    <af c f>4) <g bf c e>( <f df' f>) |
    \voiceTwo e4. c8( <f af c>4) |
    bf,4( c2 |
    
    \barNumberCheck 57
    \oneVoice df4.) <bf' df>8( <af c>4 |
    <bf df>4 c c, |
    <f, f'>4) r r |
    <f c' f>4 r r |
    <f c' f>4 r r |
    \grace { 
      << { \voiceTwo f8*3/2~ } \new Voice { f16[-\slurShapeG ^( af bf]) } >> 
    } \oneVoice <f c' f>4 r r |
    \grace { 
      << { \voiceTwo f8*3/2~ } \new Voice { f16[-\slurShapeG ^( af bf]) } >> 
    } \oneVoice <f c' f>4 r f |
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
  \partial 8 s16 s\p |
  % repeat starts here
  \repeat volta 2 {
    s2\< s8 s\! |
    s2. * 3 |
    s2 s4\mf |
    s2. |
    s2.\dim |
    s2. |
    
    \barNumberCheck 9
    s2. |
    s2.\p |
    s2.\cresc |
    s2 s4\mf |
    s2 s4\dim |
    s2. * 2 |
    s2.\p |
    
    \barNumberCheck 17
    s2. * 2 |
    s2 s4\mf |
    s2. * 2 |
    s2.-\tweak Y-offset 1 \f |
    s2.\dim |
    s2. |
    
    \barNumberCheck 25
    s2 s4\p |
    s8 s\< s2 |
    \tag layout { s8\! } \tag midi { s8\mf } s\> s4. s8\! |
    s2\< s8 s\! |
    s2\> s8 s\! |
  }
  \repeat volta 2 {
    s2.\p |
    s2. |
    s2.\mf |
    
    \barNumberCheck 33
    s2 s4\p |
    s2. |
    s2 s4\mf |
    s2\< s8 s\! |
    s4\f s2\dim |
    s2. * 2 |
    s2.\p |
    
    \barNumberCheck 41
    s2. * 2 |
    s2 s4\mf |
    s2. * 3 |
    s8 s\> s4. s8\! |
    s2.\mf |
    
    \barNumberCheck 49
    s2. |
    s2 s4\f |
    s2. * 2 |
    s4. s-\tweak Y-offset 1 \dim |
    s2. * 2 |
    s4.\> s4.\p |
    
    \barNumberCheck 57
    s2\< s8 \tag layout { s\! } \tag midi { s\f } |
    s2\> s8 s\! |
    s2.\p |
    s4. s4\< \tag layout { s8\! } \tag midi { s8\mf } |
    s2. * 2 |
    s4..\> s16\p s4 |
  }
}

tempi = {
  \partial 8 \tempo "Moderato" 4 = 138 s8
  \repeat volta 2 {
    s2. * 24 |
    
    \barNumberCheck 25
    s2. * 5 |
  }
  \repeat volta 2 {
    \set Score.tempoHideNote = ##t
    \tempo 4 = 138
    s2. * 3 |
    
    \barNumberCheck 33
    s2. * 24 |
    
    \barNumberCheck 57
    s2. * 5 |
    \tag layout { s2. * 2 }
    \tag midi {
      \alternative {
        {
          s2. |
          \tempo 4 = 126 s4 \tempo 4 = 116 s \tempo 4 = 100 s |
        }
        {
          s2 \tempo 4 = 120 s4 |
          \tempo 4 = 108 s4 \tempo 4 = 96 s \tempo 4 = 80 s |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  \partial 8 s8 s2. * 5 \break
  s2. * 6 \break
  s2. * 6 \break
  s2. * 6 \break
  s2. * 6 \pageBreak
  
  % page 2
  s2. * 7 \break
  s2. * 7 \break
  s2. * 7 \break
  s2. * 7 \break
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
