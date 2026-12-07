      * evaluate.cbl -- EVALUATE forms
       IDENTIFICATION DIVISION.
       PROGRAM-ID. EVALDEMO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-CODE   PIC 9(2) VALUE 42.
       01 WS-N      PIC 9(3) VALUE 7.
       01 WS-WORD   PIC X(6) VALUE "apple".
       PROCEDURE DIVISION.
       MAIN.
           EVALUATE WS-CODE
               WHEN 0
                   DISPLAY "zero"
               WHEN 42
                   DISPLAY "the answer"
               WHEN OTHER
                   DISPLAY "other code"
           END-EVALUATE

           EVALUATE WS-N
               WHEN 1 THRU 5
                   DISPLAY "small"
               WHEN 6 IS GREATER THAN OR EQUAL TO 5
                   DISPLAY "in range-ish"
               WHEN OTHER
                   DISPLAY "big"
           END-EVALUATE

           EVALUATE TRUE
               WHEN WS-N > 10
                   DISPLAY "n is big"
               WHEN WS-N > 5 AND WS-N < 10
                   DISPLAY "n is mid"
               WHEN WS-WORD = "banana"
                   DISPLAY "banana"
               WHEN OTHER
                   DISPLAY "truthy default"
           END-EVALUATE

           EVALUATE WS-WORD
               WHEN "apple"
                   DISPLAY "an apple a day"
               WHEN "pear" ALSO "plum"
                   DISPLAY "stone fruit"
               WHEN OTHER
                   DISPLAY "unknown fruit"
           END-EVALUATE
           STOP RUN.
