       IDENTIFICATION DIVISION.
       PROGRAM-ID. endparatest.
       DATA DIVISION.
       FILE SECTION.
       FD PFILE VALUE OF FILE-ID "build/endparatest.dat".
       01 PREC PIC X(10).
       WORKING-STORAGE SECTION.
       01 WREC PIC X(10).
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT PFILE
           MOVE "solo" TO PREC
           WRITE PREC
           CLOSE PFILE
           OPEN INPUT PFILE
           READ PFILE INTO WREC AT END EOFPARA END-READ
           DISPLAY WREC
           READ PFILE INTO WREC AT END EOFPARA END-READ
           DISPLAY "never"
           STOP RUN.
       EOFPARA.
           DISPLAY "eof-para"
           STOP RUN.
