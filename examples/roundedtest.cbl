       IDENTIFICATION DIVISION.
       PROGRAM-ID. ROUNDEDTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-F PIC 9(3)V99.
       01 WS-D PIC 9(5)V99999.
       01 WS-I PIC 9(2).
       01 WS-S PIC S9(3)V9.
       PROCEDURE DIVISION.
           COMPUTE WS-F = 10.0 / 3.0 ROUNDED
           MOVE WS-F TO WS-D
           DISPLAY WS-D
           COMPUTE WS-F = 10.0 / 3.0
           MOVE WS-F TO WS-D
           DISPLAY WS-D
           COMPUTE WS-I = 7.0 / 2.0 ROUNDED
           DISPLAY WS-I
           COMPUTE WS-I = 7.0 / 2.0
           DISPLAY WS-I
           COMPUTE WS-S = -7.0 / 3.0 ROUNDED
           DISPLAY WS-S
           STOP RUN.
