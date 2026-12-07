       IDENTIFICATION DIVISION.
       PROGRAM-ID. EVALFALSE.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-N     PIC 9(3) VALUE 7.
       PROCEDURE DIVISION.
       MAIN.
           EVALUATE FALSE
               WHEN WS-N = 7
                   DISPLAY "bad: arm1 should not fire"
               WHEN WS-N > 10
                   DISPLAY "arm fired"
               WHEN OTHER
                   DISPLAY "bad: other should not fire"
           END-EVALUATE
           STOP RUN.
