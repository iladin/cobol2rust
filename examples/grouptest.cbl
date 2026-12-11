      * Group-item support: MOVE group TO group copies the elementary
      * fields pairwise; DISPLAY of a group concatenates the field images
      * (FILLER contents included); INITIALIZE resets every field.
      * Multiple FILLERs under one parent are legal (FILLER is not a
      * referenceable name).
       IDENTIFICATION DIVISION.
       PROGRAM-ID. GROUPTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 REC-A.
          05 A-NAME PIC X(4) VALUE "ABCD".
          05 A-N1   PIC 9(3) VALUE 12.
          05 A-N2   PIC 9(3) VALUE 34.
          05 FILLER PIC X(2) VALUE "XY".
       01 REC-B.
          05 B-NAME PIC X(4).
          05 B-N1   PIC 9(3).
          05 B-N2   PIC 9(3).
          05 FILLER PIC X(2).
       01 REC-C.
          05 C-NAME PIC X(4).
          05 C-N1   PIC 9(3).
          05 FILLER PIC X(2).
       PROCEDURE DIVISION.
           MOVE REC-A TO REC-B.
           DISPLAY B-NAME "|" B-N1 B-N2.
           DISPLAY REC-B.
           INITIALIZE REC-C.
           DISPLAY "|" REC-C "|".
           STOP RUN.
