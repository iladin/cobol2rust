       IDENTIFICATION DIVISION.
       PROGRAM-ID. extendtest.
       DATA DIVISION.
       FILE SECTION.
       FD EFILE VALUE OF FILE-ID "build/extendtest.dat".
       01 EREC PIC X(10).
       WORKING-STORAGE SECTION.
       01 W2 PIC X(10).
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT EFILE
           MOVE "one" TO EREC
           WRITE EREC
           CLOSE EFILE
           OPEN EXTEND EFILE
           MOVE "two" TO EREC
           WRITE EREC
           MOVE "three" TO EREC
           WRITE EREC
           CLOSE EFILE
           OPEN INPUT EFILE
       LOOP.
           READ EFILE INTO W2
               AT END
                   GO TO DONE
               END-READ
           DISPLAY W2
           GO TO LOOP
       DONE.
           CLOSE EFILE
           STOP RUN.
