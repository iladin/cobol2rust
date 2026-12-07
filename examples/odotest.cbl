       IDENTIFICATION DIVISION.
       PROGRAM-ID. odo.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-N PIC 9(2) VALUE 3.
       01 TBL-TAB.
          05 TBL PIC X(3) OCCURS 1 TO 4 DEPENDING ON WS-N.
       PROCEDURE DIVISION.
       MAIN.
           MOVE "aaa" TO TBL(1)
           MOVE "bbb" TO TBL(2)
           MOVE "ccc" TO TBL(3)
           MOVE "ddd" TO TBL(4)
           DISPLAY TBL(1)
           DISPLAY TBL(2)
           DISPLAY TBL(3)
           DISPLAY TBL(4)
           MOVE 0 TO WS-N
           DISPLAY "trunc"
           DISPLAY TBL(2)
           MOVE 4 TO WS-N
           DISPLAY "extend"
           DISPLAY TBL(4)
           MOVE "eee" TO TBL(4)
           DISPLAY TBL(4)
           MOVE 9 TO WS-N
           MOVE "zzz" TO TBL(9)
           DISPLAY "oob-safe"
           STOP RUN.
