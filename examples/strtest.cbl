       IDENTIFICATION DIVISION.
       PROGRAM-ID. STRTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-NAME   PIC X(10) VALUE "ACME CORP".
       01 WS-SHORT  PIC X(4)  VALUE "ACME".
       PROCEDURE DIVISION.
       MAIN.
           IF WS-SHORT = "ACME"
               DISPLAY "equal literal"
           END-IF
           IF WS-NAME IS EQUAL TO "ACME CORP"
               DISPLAY "is equal"
           END-IF
           IF WS-NAME NOT = "OTHER"
               DISPLAY "not equal"
           END-IF
           IF WS-NAME = WS-SHORT
               DISPLAY "field eq field"
           ELSE
               DISPLAY "field ne field"
           END-IF
           STOP RUN.
