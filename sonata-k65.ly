%...+....1....+....2....+....3....+....4....+....5....+....6....+....7....+....

\version "2.24.0"
\include "globals.ily"

\header { 
  title = "Sonata in A major"
  opus = "K.65"
  source = "https://s9.imslp.org/files/imglnks/usimg/5/5b/IMSLP626855-PMLP333800-Sonata_K._65_(as_L._195).pdf"
}

%
% Positions and shapes
%

slurShapeA = \shape #'((0 . 0) (0 . -2) (0 . 0) (0 . 0)) \etc
slurShapeB = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0.5 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0.5 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeC = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0.5 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeD = \shape #'(
                        ((0 . 0) (0 . 0) (0 . 0) (0 . 0))
                        ((0.5 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc
slurShapeE = \shape #'(
                        ((0 . 0) (0 . 0) (3 . 0) (3 . 0))
                        ((0.5 . 0) (0 . 0) (0 . 0) (0 . 0))
                      ) \etc

%
% Music
%

global = {
  \time 3/8
  \key a \major
}

rightHandUpper = \relative { 
  \repeat volta 2 {
    a''8-. e-. cs-. |
    a8-. e-. cs |
    a16-. r r8 r16 e'( |
    fs16)\noBeam a'( fs d a fs |
    e16) r r8 r16 e( |
    fs16)\noBeam a'( fs d a fs |
    e16) r r8 r16 e( |
    fs16)\noBeam a'( fs d a fs |
    
    \barNumberCheck 9
    e16) r r8 r16 e( |
    cs16 e b e a, ds |
    \override Parentheses.font-size = #-2
    <b \parenthesize e>16-.) r r8 r16 b( |
    cs16)\noBeam e'( cs a e cs |
    b16) r r8 r16 b( |
    cs16)\noBeam e'( cs a e cs |
    b16) r r8 r16 b( |
    cs16)\noBeam e'( cs a e cs |
    
    \barNumberCheck 17
    b16) r r8 r16 b_( |
    c16 cs d ds e fs |
    g16 gs a g \voiceFour fs[ e] |
    \oneVoice ds16) b'-\slurShapeB ( e, g fs a |
    gs!16 e' a, c b d |
    cs!16 a' ds, fs e as |
    b16 fs ds b gs' e |
    fs16 ds b fs' gs e |
    
    \barNumberCheck 25
    fs16 ds b fs' gs e |
    \voiceFour fs16 e ds cs b a |
    gs16 fs e b' cs a |
    \oneVoice b16 gs e b' cs a |
    b16 gs e b' cs a |
    b16 a gs fs e gs |
    fs16 e ds cs b ds |
    \voiceFour e16 fs gs e fs ds |
    
    \barNumberCheck 33
    \oneVoice <e gs>16 b cs a b gs |
    cs8-.) b-. a-. |
    gs4.-> |
  }
  \repeat volta 2 {
    e8-.^\f gs-. b-. |
    e8-. gs-. b-. |
    e8-. r r |
    s4. |
    \voiceOne r16 e( d cs b d |
    
    \barNumberCheck 41
    \oneVoice cs16-.) r r8 r16 e,( |
    fs16)\noBeam a'( fs d a fs |
    e16) r r8 r16 e( |
    fs16)\noBeam a'( fs d a fs |
    e16) r r8 r16 e( |
    cs16 e b e a, ds |
    e16[) g]_(  fs b8 as16 |
    \voiceFour b8 cs b~ |
    
    \barNumberCheck 49
    b16 as b cs fs,8) |
    g8( fs e~ |
    e16 ds e fs e gs!~ |
    gs16 fs8 e ds16 |
    e4) s8 |
    fs8( e d |
    \hideNoteHead e16) \oneVoice r16 r8 r16 e( |
    fs16)\noBeam a'( fs d a fs |
    
    \barNumberCheck 57
    e16) r r8 r16 e( |
    fs16)\noBeam a'( fs d a fs |
    e16) r r8 r16 e( |
    cs16 e b e a, ds |
    <b \parenthesize e>16) r r8 r16 b( |
    cs16)\noBeam e'( cs a e cs |
    b16) r r8 r16 b( |
    cs16)\noBeam e'( cs a e cs |
    
    \barNumberCheck 65
    b16) r r b'-\slurShapeE ( cs a |
    b16 gs e b' cs a |
    b16 gs e b' cs a |
    b16 gs e gs a cs^~ |
    \voiceOne cs16 b8 a gs16 |
    \oneVoice a16 e fs d e cs |
    fs8-.) e-. d-. |
    <a cs>8( d-.) cs-. |
    
    \barNumberCheck 73
    b8-. a-. gs-. |
    \appoggiatura { gs8 } a4. |
  }
}

rightHandLower = \relative {
  \repeat volta 2 {
    s4. * 16 |
    
    \barNumberCheck 17
    s4. * 2 |
    s4 \voiceOne c''8-> |
    s4. * 5 |
    
    \barNumberCheck 25
    s4. |
    s4 ds8 |
    e8 s4 |
    s4. * 4 |
    s8 b s |
    
    \barNumberCheck 33
    s4. * 3 |
  }
  \repeat volta 2 {
    s4. * 3 |
    \oneVoice r16 cs_( b a gs b |
    \voiceFour a4 gs8) |
    
    \barNumberCheck 41
    s4. * 7 |
    \voiceOne r16 d'-\slurShapeC ( cs fs8 es16 |
    
    \barNumberCheck 49
    fs4)~ fs16 \offsetPositions #'(1.5 . 2) d(~ |
    d16 cs8 b as16 |
    b4.) |
    cs8( b a~ |
    a16 gs a b e, cs'~ |
    cs16 b8 a gs16 |
    <e a>16) s s4 |
    s4. |
    
    \barNumberCheck 57
    s4. * 8 |
    
    \barNumberCheck 65
    s4. * 4 |
    \voiceFour fs8( e d) |
    s4. * 3 |
    
    \barNumberCheck 73
    s4. * 2 |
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
    s4. * 32 |
    
    \barNumberCheck 33
    s4. * 3 |
  }
  \repeat volta 2 {
    s4. * 5 |
    
    \barNumberCheck 41
    s4. * 8 |
    
    \barNumberCheck 49
    s4. |
    \voiceThree e'8( d cs |
    \oneVoice b8. a!16 gs!8) |
    s4. * 2 |
    \voiceThree d'8( cs b |
    \hideNoteHead cs16) s s4 |
    s4. |
    
    \barNumberCheck 57
    s4. * 8 |
    
    \barNumberCheck 65
    s4. * 4 |
    d8-. cs( b) |
    s4. * 3 |
    
    \barNumberCheck 73
    s4. * 2 |
  }
}

leftHandLower = \relative {
  \repeat volta 2 {
    R4. * 2 |
    r16 a,( cs e a cs |
    d16) r r8 r16 d( |
    cs16)\noBeam a,( cs e a cs |
    d16) r r8 r16 d( |
    cs16)\noBeam a,( cs e a cs |
    d16) r r8 r16 d( |
    
    \barNumberCheck 9
    cs16)\noBeam a,( cs e a) r |
    a8-. gs-. fs-. |
    gs16-.\noBeam e,-\slurShapeA ( gs b e gs |
    a16) r r8 r16 a( |
    gs16)\noBeam e,-\slurShapeA ( gs b e gs |
    a16) r r8 r16 a( |
    gs16)\noBeam e,-\slurShapeA ( gs b e gs |
    a16) r r8 r16 a( |
    
    \barNumberCheck 17
    gs16)\noBeam e,_( gs b e gs |
    a16 g fs b g fs |
    e16 d c b a8 |
    \override Parentheses.font-size = #-2
    \parenthesize b16)\noBeam b'( c cs d ds |
    e8)\noBeam \clef treble f16( fs g gs |
    \stemUp a8-.) b-. c-. |
    \stemNeutral b8-. r b'-. |
    \clef bass b,,,8-> r \clef treble b'''-. |
    
    \barNumberCheck 25
    \clef bass b,,,8-> r \clef treble b'''-. |
    \clef bass b,,,8-> r r |
    e,8-> r \clef treble e'''-. |
    \clef bass e,,,8-> r \clef treble e'''-. |
    \clef bass e,,,8-> r \clef treble e'''-. |
    \clef bass e,,,8-> r e-. |
    b'8.-> a'16( gs fs |
    e8-.) b'-. b,-. |
    
    \barNumberCheck 33
    e,8-> r r |
    a'16( fs gs e fs ds) |
    <e, e'>4.-> |
  }
  \repeat volta 2 {
    R4. * 2 |
    r16 e( gs b e gs |
    b16 e d cs b d |
    cs8 b) e-. |
    
    \barNumberCheck 41
    a16-.\noBeam a,,( cs e a cs |
    d16) r r8 r16 d( |
    cs16)\noBeam a,( cs e a cs |
    d16) r r8 r16 d( |
    cs16)\noBeam a,( cs e a) r |
    a8( gs fs |
    e8-.) d'!-\slurShapeD ( <cs e> |
    b8. a16 gs!8 |
    
    \barNumberCheck 49
    fs8. e16 <d d'>8) |
    \voiceTwo e8 fs4 |
    s4. |
    \oneVoice a8( b b, |
    e8.) d'!16( cs8) |
    \voiceTwo d,8-. e4( |
    \oneVoice <\parenthesize a cs>16)\noBeam a,( cs e a cs |
    d16) r r8 r16 d( |
    
    \barNumberCheck 57
    cs16)\noBeam a,( cs e a cs |
    d16) r r8 r16 d( |
    cs16)\noBeam a,( cs e a) r |
    a8( gs fs |
    gs16-.)\noBeam e,( gs b e gs |
    a16) r r8 r16 a( |
    gs16)\noBeam e,-\slurShapeA ( gs b e gs |
    a16) r r8 r16 a( |
    
    \barNumberCheck 65
    gs16)\noBeam e,( e') r16 \clef treble e''8-. |
    \clef bass e,,,8-> r \clef treble e'''-. |
    \clef bass e,,,8-> r \clef treble e'''-. |
    \clef bass e,,,8.->\noBeam d''16(\noBeam cs8) |
    \voiceTwo d,8-. e4 |
    \oneVoice a,8 r r |
    d'16( b cs a b gs) |
    a,16( e' fs d e cs |
    
    \barNumberCheck 73
    d16 b cs a b e, |
    a4.) |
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
  % \override Hairpin.after-line-breaking = ##f
  \override DynamicTextSpanner.style = #'none
  \repeat volta 2 {
    s4.\f |
    s4. |
    s16 s16\p s4 |
    s4.\cresc |
    s4. * 4 |
    
    \barNumberCheck 9
    s4.\f |
    s4. |
    s16 s\p s4 |
    s4.\cresc |
    s4. * 2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 17
    s16 s\p s4 |
    s4.-\tweak Y-offset -1 \cresc |
    s4 s8-\tweak Y-offset -2 \f |
    s16 s\p s4 |
    s16 s\cresc s4 |
    s4. |
    s4.\f |
    s4. |
    
    \barNumberCheck 25
    s4. * 2 |
    s8\> s16\! s8.\p |
    s4.\cresc |
    s4. * 2 |
    s4.\f |
    s4. |
    
    \barNumberCheck 33
    s4. * 3 |
  }
  \repeat volta 2 {
    s4. * 5 |
    
    \barNumberCheck 41
    s16 s\p s4 |
    s4.-\tweak Y-offset 1 \cresc |
    s4. * 2 |
    s4.\f |
    s4. |
    s16 s\p s4 |
    s4.\cresc |
    
    \barNumberCheck 49
    s4\f s16 s-\tweak X-offset -1.25 \mf |
    s4. * 5 |
    s16 s\p s4 |
    s4.\cresc |
    
    \barNumberCheck 57
    s4. * 2 |
    s4.\f |
    s4. |
    s16 s-\tweak Y-offset -1 \p s4 |
    s4.\cresc |
    s4. * 2 |
    
    \barNumberCheck 65
    s4.\f |
    s4. * 7 |
    
    \barNumberCheck 73
    s4. * 2 |
  }
}

pedal = {
  % TODO None
}

tempi = {
  \repeat volta 2 {
    \tempo "Allegro" 4. = 88
    s4. * 32 |
    
    \barNumberCheck 33
    s4. |
    \set Score.tempoHideNote = ##t
    s8 \tempo 4. = 80 s \tempo 4. = 72 s |
    \tempo 4. = 66 s4. |
  }
  \repeat volta 2 {
    \tempo 4. = 88
    s4. * 5 |
    
    \barNumberCheck 41
    s4. * 32 |
    
    \barNumberCheck 73
    \tag layout { s4. * 2 | }
    \tag midi {
      \alternative {
        {
          s8 \tempo 4. = 80 s \tempo 4. = 72 s |
          \tempo 4. = 66 s4. |
        }
        {
          \tempo 4. = 76 s8 \tempo 4. = 66 s \tempo 4. = 58 s |
          \tempo 4. = 50 s4. |
        }
      }
    }
  }
}

forceBreaks = {
  % page 1
  s4. * 6 \break
  s4. * 6 \break
  s4. * 6 \break
  s4. * 5 \break
  s4. * 6 \break
  s4. * 6 \pageBreak
  
  % page 2
  s4. * 7 \break
  s4. * 6 \break
  s4. * 7 \break
  s4. * 6 \break
  s4. * 6 \break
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
