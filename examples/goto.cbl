      * goto.cbl -- loop with GO TO and a conditional
       IDENTIFICATION DIVISION.
       PROGRAM-ID. GOTO-DEMO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-N PIC 9(3) VALUE 1.
       PROCEDURE DIVISION.
       MAIN.
       LOOP.
           DISPLAY "n: " WS-N
           ADD 1 TO WS-N
           IF WS-N <= 3
               GO TO LOOP
           END-IF
           DISPLAY "done counting"
           STOP RUN.
