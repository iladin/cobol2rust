       IDENTIFICATION DIVISION.
       PROGRAM-ID. rewritetest.
       DATA DIVISION.
       FILE SECTION.
       FD RFILE VALUE OF FILE-ID "build/rewritetest.dat".
       01 RREC PIC X(10).
       WORKING-STORAGE SECTION.
       01 WREC PIC X(10).
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT RFILE
           MOVE "alpha" TO RREC
           WRITE RREC
           MOVE "beta" TO RREC
           WRITE RREC
           MOVE "gamma" TO RREC
           WRITE RREC
           CLOSE RFILE
           OPEN I-O RFILE
           READ RFILE INTO WREC AT END DISPLAY "eof" END-READ
           MOVE "ALPHA!" TO RREC
           REWRITE RREC
           READ RFILE INTO WREC AT END DISPLAY "eof" END-READ
           MOVE "BETA!!" TO RREC
           REWRITE RREC
           READ RFILE INTO WREC AT END DISPLAY "eof" END-READ
           MOVE "GAMMA!" TO RREC
           REWRITE RREC
           CLOSE RFILE
           OPEN INPUT RFILE
       LP.
           READ RFILE INTO WREC AT END GO TO DN END-READ
           DISPLAY WREC
           GO TO LP
       DN.
           CLOSE RFILE
           STOP RUN.
