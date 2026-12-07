       IDENTIFICATION DIVISION.
       PROGRAM-ID. STRINGTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-OUT    PIC X(30).
       01 WS-MID    PIC X(10).
       01 WS-TAIL   PIC X(10).
       01 WS-COUNT  PIC 9(3).
       01 WS-FULL   PIC X(40).
       01 WS-N1     PIC 9(4).
       01 WS-N2     PIC 9(4).
       PROCEDURE DIVISION.
       MAIN.
           STRING "Hello, " "world" DELIMITED BY SIZE INTO WS-OUT
           DISPLAY WS-OUT

           STRING WS-MID DELIMITED BY ALL " "
                  "COBOL" DELIMITED BY SIZE
                  "!" INTO WS-OUT
           DISPLAY WS-OUT

           MOVE "one,two,three" TO WS-FULL
           UNSTRING WS-FULL DELIMITED BY ","
               INTO WS-MID WS-TAIL WS-OUT
               COUNT IN WS-COUNT
           DISPLAY WS-MID "|" WS-TAIL "|" WS-OUT "|" WS-COUNT

           MOVE "7|42" TO WS-FULL
           UNSTRING WS-FULL DELIMITED BY "|"
               INTO WS-N1 WS-N2
           DISPLAY WS-N1 WS-N2
           STOP RUN.
