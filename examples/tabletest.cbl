       IDENTIFICATION DIVISION.
       PROGRAM-ID. tabletest.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 TBL PIC X(5) OCCURS 3 TIMES.
       01 NUMS PIC 9(2) OCCURS 4 TIMES.
       01 SUB PIC 9(2).
       01 TOT PIC 9(4).
       PROCEDURE DIVISION.
       MAIN.
           MOVE "one" TO TBL(1)
           MOVE "two" TO TBL(2)
           MOVE "three" TO TBL(3)
           MOVE 10 TO NUMS(1)
           MOVE 20 TO NUMS(2)
           MOVE 30 TO NUMS(3)
           MOVE 40 TO NUMS(4)
           DISPLAY TBL(2)
           SET SUB TO 3
           DISPLAY TBL(SUB)
           ADD NUMS(SUB) TO TOT
           DISPLAY TOT
           ADD 1 TO SUB
           ADD NUMS(SUB) TO TOT
           DISPLAY TOT
           COMPUTE TOT = TOT + NUMS(1)
           DISPLAY TOT
           MOVE "xyz" TO TBL(1)
           DISPLAY TBL(1)
           MOVE "q" TO TBL(9)
           DISPLAY "oob-safe"
           INITIALIZE TBL
           DISPLAY TBL(2)
           STOP RUN.
