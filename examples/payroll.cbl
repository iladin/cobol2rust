      * payroll.cbl -- arithmetic, PERFORM, PERFORM UNTIL, IF/ELSE,
      * paragraphs with return, decimal PICs
       IDENTIFICATION DIVISION.
       PROGRAM-ID. PAYROLL.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-EMP-ID        PIC 9(4) VALUE 0.
       01 WS-NAME          PIC X(10) VALUE "alice".
       01 WS-HOURS         PIC 9(2)V99 VALUE 0.
       01 WS-RATE          PIC 9(2)V99 VALUE 0.
       01 WS-GROSS         PIC 9(6)V99 VALUE 0.
       01 WS-TAX           PIC 9(6)V99 VALUE 0.
       01 WS-NET           PIC 9(6)V99 VALUE 0.
       01 WS-BONUS         PIC 9(3)V99 VALUE 0.
       01 WS-COUNT         PIC 9(3) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           MOVE "ACME CORP" TO WS-NAME
           MOVE 25 TO WS-EMP-ID
           PERFORM CALC-PAY
           DISPLAY "employee: " WS-NAME
           DISPLAY "gross: " WS-GROSS
           DISPLAY "tax: " WS-TAX
           DISPLAY "net: " WS-NET
           IF WS-NET > 500
               DISPLAY "high earner"
           ELSE
               DISPLAY "standard earner"
           END-IF
           STOP RUN.
       CALC-PAY.
           MOVE 37.50 TO WS-HOURS
           MOVE 22.25 TO WS-RATE
           COMPUTE WS-GROSS = WS-HOURS * WS-RATE
           COMPUTE WS-TAX = WS-GROSS * 0.2
           COMPUTE WS-NET = WS-GROSS - WS-TAX
           PERFORM LOOP-DEMO
           EXIT PARAGRAPH.
       LOOP-DEMO.
           MOVE 0 TO WS-COUNT
           PERFORM UNTIL WS-COUNT >= 3
               ADD 1 TO WS-COUNT
               IF WS-COUNT = 2
                   DISPLAY "count is two"
               END-IF
           END-PERFORM
           COMPUTE WS-BONUS = WS-COUNT * 10.5
           DISPLAY "bonus: " WS-BONUS
           EXIT PARAGRAPH.
