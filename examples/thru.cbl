       IDENTIFICATION DIVISION.
       PROGRAM-ID. THRUTEST.
       PROCEDURE DIVISION.
       MAIN.
           PERFORM PARA-A THRU PARA-C
           DISPLAY "done"
           STOP RUN.
       PARA-A.
           DISPLAY "in A".
       PARA-B.
           DISPLAY "in B".
       PARA-C.
           DISPLAY "in C".
