       IDENTIFICATION DIVISION.
       PROGRAM-ID. notendtest.
       DATA DIVISION.
       FILE SECTION.
       FD NFILE VALUE OF FILE-ID "build/notendtest.dat".
       01 NREC PIC X(10).
       WORKING-STORAGE SECTION.
       01 WREC PIC X(10).
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT NFILE
           MOVE "one line" TO NREC
           WRITE NREC
           CLOSE NFILE
           OPEN INPUT NFILE
           READ NFILE INTO WREC
               AT END
                   DISPLAY "eof"
               NOT AT END
                   DISPLAY "got it"
               END-READ
           DISPLAY WREC
           READ NFILE INTO WREC
               AT END
                   DISPLAY "eof"
               NOT AT END
                   DISPLAY "never"
               END-READ
           CLOSE NFILE
           STOP RUN.
