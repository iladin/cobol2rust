       IDENTIFICATION DIVISION.
       PROGRAM-ID. EDITMISC.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-E PIC +ZZ9.99.
       01 WS-F PIC ZZZBZZ.
       01 WS-G PIC $ZZ9.
       01 WS-H PIC **99.
       01 WS-I PIC 999-.
       01 WS-J PIC ZZZ9.
       PROCEDURE DIVISION.
           MOVE -42.5 TO WS-E
           DISPLAY WS-E
           MOVE 12 TO WS-F
           DISPLAY WS-F
           MOVE 99 TO WS-G
           DISPLAY WS-G
           MOVE 0 TO WS-H
           DISPLAY WS-H
           MOVE 7 TO WS-I
           DISPLAY WS-I
           MOVE 0 TO WS-J
           DISPLAY WS-J
           STOP RUN.
