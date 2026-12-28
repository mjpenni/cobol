       IDENTIFICATION DIVISION.
       PROGRAM-ID. LANYARD-TAG.

       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  WS-USER-INPUT.
           05  WS-FIRST-NAME     PIC X(15).
           05  WS-LAST-NAME      PIC X(15).
           05  WS-BIRTHDAY       PIC X(10).
           05  WS-EMP-ID         PIC X(10).

       01  WS-FULL-NAME          PIC X(31).

       01  WS-TAG-LINES.
           05  WS-BORDER         PIC X(36) VALUE ALL "*".
           05  WS-LANYARD        PIC X(36) VALUE 
               "               \   /                ".
           05  WS-CLIP           PIC X(36) VALUE 
               "                [O]                 ".
           05  WS-BLANK-LINE     PIC X(36) VALUE 
               "*                                  *".
           05  WS-NAME-LINE.
               10  FILLER        PIC X(02) VALUE "* ".
               10  OUT-NAME      PIC X(32).
               10  FILLER        PIC X(02) VALUE " *".
           05  WS-BDAY-LINE.
               10  FILLER        PIC X(08) VALUE "* BDAY: ".
               10  OUT-BDAY      PIC X(26).
               10  FILLER        PIC X(02) VALUE " *".
           05  WS-ID-LINE.
               10  FILLER        PIC X(08) VALUE "* ID #: ".
               10  OUT-ID        PIC X(26).
               10  FILLER        PIC X(02) VALUE " *".

       PROCEDURE DIVISION.
       MAIN-LOGIC.
           DISPLAY "Enter First Name: " WITH NO ADVANCING
           ACCEPT WS-FIRST-NAME

           DISPLAY "Enter Last Name:  " WITH NO ADVANCING
           ACCEPT WS-LAST-NAME

           DISPLAY "Enter Birthday (MM/DD/YYYY): " 
               WITH NO ADVANCING
           ACCEPT WS-BIRTHDAY

           DISPLAY "Enter Employee Number: " WITH NO ADVANCING
           ACCEPT WS-EMP-ID

           STRING WS-FIRST-NAME DELIMITED BY SPACE
                  " "           DELIMITED BY SIZE
                  WS-LAST-NAME  DELIMITED BY SPACE
                  INTO WS-FULL-NAME
           END-STRING

           MOVE WS-FULL-NAME TO OUT-NAME
           MOVE WS-BIRTHDAY  TO OUT-BDAY
           MOVE WS-EMP-ID    TO OUT-ID

           DISPLAY SPACE
           DISPLAY WS-LANYARD
           DISPLAY WS-CLIP
           DISPLAY WS-BORDER
           DISPLAY WS-BLANK-LINE
           DISPLAY WS-NAME-LINE
           DISPLAY WS-BLANK-LINE
           DISPLAY WS-BDAY-LINE
           DISPLAY WS-ID-LINE
           DISPLAY WS-BLANK-LINE
           DISPLAY WS-BORDER

           STOP RUN.

