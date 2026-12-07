       IDENTIFICATION DIVISION.
       PROGRAM-ID. searchtest.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 NAMES PIC X(5) OCCURS 4 TIMES.
       01 SUB PIC 9(2).
       PROCEDURE DIVISION.
       MAIN.
           MOVE "pear" TO NAMES(1)
           MOVE "fig" TO NAMES(2)
           MOVE "kiwi" TO NAMES(3)
           MOVE "date" TO NAMES(4)
           SEARCH NAMES VARYING SUB
               WHERE NAMES(SUB) = "fig"
               DISPLAY "found" SUB
           END-SEARCH
           SEARCH NAMES VARYING SUB
               WHERE NAMES(SUB) = "zzz"
               AT END
                   DISPLAY "none"
           END-SEARCH
           SEARCH ALL NAMES VARYING SUB
               WHEN NAMES(SUB) = "kiwi"
                   DISPLAY "all-kiwi"
               WHEN NAMES(SUB) = "pear"
                   DISPLAY "all-pear"
               AT END
                   DISPLAY "all-none"
           END-SEARCH
           DISPLAY SUB
           SEARCH ALL NAMES VARYING SUB
               WHEN NAMES(SUB) = "zzz"
                   DISPLAY "should-not-happen"
               AT END
                   DISPLAY "all-none2"
           END-SEARCH
           STOP RUN.
