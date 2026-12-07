       IDENTIFICATION DIVISION.
       PROGRAM-ID. TIMESTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-COUNTER PIC 9(3) VALUE 0.
       01 WS-N       PIC 9(2) VALUE 3.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM 3 TIMES
               ADD 1 TO WS-COUNTER
               DISPLAY "tick"
           END-PERFORM
           DISPLAY "inline done: " WS-COUNTER
           PERFORM BEEP 2 TIMES
           DISPLAY "para done: " WS-COUNTER
           STOP RUN.
       BEEP.
           ADD 10 TO WS-COUNTER
           DISPLAY "beep".
