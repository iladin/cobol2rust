       IDENTIFICATION DIVISION.
       PROGRAM-ID. COUNTSTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-SRC   PIC X(20) VALUE "one,two,three".
       01 WS-A     PIC X(5).
       01 WS-B     PIC X(5).
       01 WS-C     PIC X(5).
       01 WS-D     PIC X(5).
       01 C1       PIC 9(2) VALUE 0.
       01 C2       PIC 9(2) VALUE 0.
       01 C3       PIC 9(2) VALUE 0.
       01 C4       PIC 9(2) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           UNSTRING WS-SRC DELIMITED BY ","
               INTO WS-A WS-B WS-C WS-D
               COUNTS IN C1 C2 C3 C4
           END-UNSTRING
           DISPLAY C1 C2 C3 C4
           DISPLAY WS-A
           DISPLAY WS-B
           DISPLAY WS-C
           STOP RUN.
