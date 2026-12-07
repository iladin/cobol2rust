       IDENTIFICATION DIVISION.
       PROGRAM-ID. VARYINGTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-I    PIC 9(2) VALUE 0.
       01 WS-SUM  PIC 9(4) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 5
               ADD WS-I TO WS-SUM
               DISPLAY "i=" WS-I
           END-PERFORM
           DISPLAY "sum=" WS-SUM
           PERFORM VARYING WS-I FROM 10 BY -5 UNTIL WS-I < 1
               DISPLAY "down=" WS-I
           END-PERFORM
           STOP RUN.
