       IDENTIFICATION DIVISION.
       PROGRAM-ID. sorttest.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NUMS PIC 9(2) OCCURS 5 TIMES.
       01 NAMES PIC X(5) OCCURS 4 TIMES.
       01 SCORES PIC 9(1)V9(1) OCCURS 3 TIMES.
       PROCEDURE DIVISION.
       MAIN.
           MOVE 30 TO NUMS(1)
           MOVE 10 TO NUMS(2)
           MOVE 50 TO NUMS(3)
           MOVE 20 TO NUMS(4)
           MOVE 40 TO NUMS(5)
           SORT NUMS DESCENDING
           DISPLAY NUMS(1)
           DISPLAY NUMS(2)
           DISPLAY NUMS(3)
           DISPLAY NUMS(4)
           DISPLAY NUMS(5)
           MOVE "pear" TO NAMES(1)
           MOVE "apple" TO NAMES(2)
           MOVE "fig" TO NAMES(3)
           MOVE "banana" TO NAMES(4)
           SORT NAMES ASCENDING
           DISPLAY NAMES(1)
           DISPLAY NAMES(2)
           DISPLAY NAMES(3)
           DISPLAY NAMES(4)
           COMPUTE SCORES(1) = 7.0 / 2.0
           COMPUTE SCORES(2) = 2.1
           COMPUTE SCORES(3) = 1.9
           SORT SCORES
           DISPLAY SCORES(1)
           DISPLAY SCORES(2)
           DISPLAY SCORES(3)
           STOP RUN.
