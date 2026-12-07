       IDENTIFICATION DIVISION.
       PROGRAM-ID. TESTAFTER.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-I     PIC 9(3) VALUE 0.
       01 WS-J     PIC 9(3) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM UNTIL WS-I >= 3
               DISPLAY "loop body"
               ADD 1 TO WS-I
           END-PERFORM
           DISPLAY "test-before i=" WS-I
           MOVE 0 TO WS-I
           PERFORM UNTIL WS-I >= 0 WITH TEST AFTER
               ADD 1 TO WS-I
           END-PERFORM
           DISPLAY "test-after i=" WS-I
           PERFORM VARYING WS-J FROM 1 BY 1 UNTIL WS-J > 2 WITH TEST AFTER
               DISPLAY "vary body"
           END-PERFORM
           STOP RUN.
