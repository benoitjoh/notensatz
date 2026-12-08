\version "2.20.0"

piecename_footerline = "Dona (Chorus)"
\include "header.ily"


\include "../_common/footers.ily"
\footer_common_with_pagenum 


\header {
  arranger = \markup \italic "Orakel"
  instrument = "- Chorus -"
  }
\paper {
  system-system-spacing.padding = #7.8
  ragged-last-bottom = ##t
}

\markup \vspace #1 % space between header and score

% -- music and text ------------------------------------------------
\include "lyrics.ily"


voice_chords = \chordmode {
  a1:7 d:m c f 
  a1:7 d:m a2:7 a4:7  a4:7 d1:m
  
}

voice_vocal = \fixed c' { 
  %\tieDashed \slurDashed
   e8 e e e g4 g          |f8 g a2.          | g8 g g g c'4 8 bes | a2. r4     |
   e8 e e e g4  g         |f8 g a2. | a8 e f g f4 e      | d2. r4 
 \bar "|."
}

voice_vocal_two = \fixed c' { 
   cis8 cis cis cis e4 e |d8 e f2.           | c8 8 8 8 e4 8 8     | f2. r4 |  \break
   cis8 cis cis cis e4  e|d8 e f2.  | cis8 cis d e d4 cis   | d2. r4 

}

voice_vocal_three = \fixed c' { 
   a,8 8 8 8 cis4 4      | d8 cis d e f2  | e8 8 8 d8 c4 d8 e8  | f4 c a, c |
   a,8 8 8 8 4   b,8 cis | d8 cis d e f2  | e8 8 8 8 d4 cis     | d2. r4  |
}

voice_vocal_four = \fixed c' { 
   a8 8 8 8 cis'4 4       | d'8 cis' d' e' f' e' d'4 | c'8 8  e'8 8  g'4 8 f'| f'2. r4 |
   cis'8 8 8 d' e'4 cis'4 | d'8 cis' d' e' f'4 d'    | a8 8 8 8 cis'4 a      | d'2. r4 |
}


% -- container ---------------------------------------------
\score {
  <<
    \new ChordNames {
      \voice_chords 
      }
    \new StaffGroup <<

      \new Staff \with {instrumentName = "Sopran" } {
          \voice_vocal_four
        } 
    \new Staff \with {instrumentName = \markup {"Lead/Tenor" } } {
      
       \new Voice = "lead" { 
            << 
              
              \new Voice  = "lead" {
                  \voiceOne \voice_vocal }  % refrain, 2 voices
              
              \new Voice = "two" {
                  \voiceTwo \magnifyMusic #0.7 
                  \voice_vocal_two}  % second voice smaller notes
            >> 
       }
        }
   
      \new Lyrics 
        \stanza_one
        
        
      \new Staff \with {instrumentName = "Altus" } {
         \voice_vocal_three
        } 
      >>
  >>
  
  \layout { }
  \midi { \tempo 4=100 }
}