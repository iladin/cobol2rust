       IDENTIFICATION DIVISION.
       PROGRAM-ID. ACCEPTTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-D  PIC 9(6).
       01 WS-Y  PIC 9(2).
       01 WS-M  PIC 9(2).
       01 WS-DY PIC 9(2).
       PROCEDURE DIVISION.
           ACCEPT WS-D FROM DATE
           COMPUTE WS-Y = WS-D / 10000
           COMPUTE WS-M = WS-D / 100 - WS-Y * 100
           COMPUTE WS-DY = WS-D - WS-M * 100 - WS-Y * 10000
           IF WS-M >= 1 AND WS-M <= 12 AND WS-DY >= 1 AND WS-DY <= 31
               DISPLAY "date-ok"
           ELSE
               DISPLAY "date-bad"
           END-IF
           STOP RUN.
