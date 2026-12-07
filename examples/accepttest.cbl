       IDENTIFICATION DIVISION.
       PROGRAM-ID. ACCEPTTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-D PIC 9(8).
       PROCEDURE DIVISION.
           ACCEPT WS-D FROM DATE
           IF WS-D > 19000000 AND WS-D < 21000000
               DISPLAY "date-ok"
           ELSE
               DISPLAY "date-bad"
           END-IF
           STOP RUN.
