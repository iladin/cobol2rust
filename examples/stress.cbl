      * stress.cbl -- exercises the rest of the supported subset
       IDENTIFICATION DIVISION.
       PROGRAM-ID. STRESS.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-REC.
           05 WS-ITEM-COST   PIC 9(3)V99 VALUE 12.50.
           05 WS-ITEM-QTY    PIC 9(3) VALUE 4.
       01 WS-TOTAL           PIC 9(5)V99 VALUE 0.
       01 WS-REMAINDER       PIC 9(5)V99 VALUE 0.
       01 WS-FLAG            PIC 9(1) VALUE 0.
       01 WS-NAME            PIC X(8) VALUE "cobol".
       PROCEDURE DIVISION.
       MAIN.
           COMPUTE WS-TOTAL = WS-ITEM-COST * WS-ITEM-QTY
           DISPLAY "total: " WS-TOTAL
           SUBTRACT 2.50 FROM WS-TOTAL
           DISPLAY "after subtract: " WS-TOTAL
           DIVIDE WS-TOTAL BY 4 GIVING WS-REMAINDER
           DISPLAY "divided: " WS-REMAINDER
           SET WS-FLAG TO 1
           IF WS-FLAG = 1 AND WS-TOTAL > 0
               DISPLAY "flag set and total positive"
           END-IF
           IF NOT (WS-FLAG = 0)
               DISPLAY "not zero branch taken"
           END-IF
           INITIALIZE WS-FLAG
           DISPLAY "flag reinitialized: " WS-FLAG
           MOVE 7 TO WS-ITEM-QTY
           ADD WS-ITEM-QTY 3 TO WS-TOTAL
           DISPLAY "final total: " WS-TOTAL
           STOP RUN.
