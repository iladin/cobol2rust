       IDENTIFICATION DIVISION.
       PROGRAM-ID. filetest.
       DATA DIVISION.
       FILE SECTION.
       FD DATFILE VALUE OF FILE-ID "build/filetest.dat".
       01 DREC PIC X(20).
       WORKING-STORAGE SECTION.
       01 WREC PIC X(20).
       01 MSG  PIC X(13) VALUE "end of file  ".
       PROCEDURE DIVISION.
       MAIN.
           OPEN OUTPUT DATFILE
           MOVE "first line" TO DREC
           WRITE DREC
           MOVE "second line" TO DREC
           WRITE DREC
           CLOSE DATFILE
           OPEN INPUT DATFILE
           READ DATFILE INTO WREC
               AT END
                   DISPLAY MSG
               END-READ
           DISPLAY WREC
           READ DATFILE INTO WREC
               AT END
                   DISPLAY MSG
               END-READ
           DISPLAY WREC
           READ DATFILE INTO WREC
               AT END
                   DISPLAY MSG
               END-READ
           CLOSE DATFILE
           STOP RUN.
