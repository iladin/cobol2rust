       IDENTIFICATION DIVISION.
       PROGRAM-ID. IFPERFORM.
      *> M9 regression: a PERFORM VARYING or PERFORM paragraph that is the
      *> last statement of an IF branch must exit/return past END-IF --
      *> not fall into the ELSE code -- and float store-truncation must
      *> survive large magnitudes (repr-noise rounded off, not truncated).
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 CTR PIC 9(3) VALUE 0.
       01 IDX PIC 9(2) VALUE 0.
       01 NM PIC X(6) VALUE "alpha".
       01 VAL PIC S9(7)V999 VALUE 0.
       PROCEDURE DIVISION.
           IF NM = "alpha"
               PERFORM VARYING IDX FROM 1 BY 1 UNTIL IDX > 3
                   ADD 1 TO CTR
               END-PERFORM
           ELSE
               ADD 100 TO CTR
           END-IF
           DISPLAY CTR
           IF NM = "alpha"
               PERFORM SUB-RTN
           ELSE
               ADD 1000 TO CTR
           END-IF
           DISPLAY CTR
           MOVE -641223.928 TO VAL
           DISPLAY VAL
           STOP RUN.
       SUB-RTN.
           ADD 10 TO CTR.
