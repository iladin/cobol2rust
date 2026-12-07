       IDENTIFICATION DIVISION.
       PROGRAM-ID. EDITTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-A PIC ZZZ,ZZ9.99.
       01 WS-B PIC $$$9.99.
       01 WS-C PIC **9.99.
       01 WS-D PIC ZZZ9.
       PROCEDURE DIVISION.
           MOVE 1234.56 TO WS-A
           DISPLAY WS-A
           MOVE 78.9 TO WS-A
           DISPLAY WS-A
           MOVE 1234.56 TO WS-B
           DISPLAY WS-B
           MOVE 12.34 TO WS-B
           DISPLAY WS-B
           MOVE 5 TO WS-C
           DISPLAY WS-C
           MOVE 42 TO WS-D
           DISPLAY WS-D
           MOVE -42 TO WS-D
           DISPLAY WS-D
           STOP RUN.
