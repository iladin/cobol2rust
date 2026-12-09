      * DIVIDE ... GIVING ... REMAINDER semantics, pinned against
      * GnuCOBOL 3.1.2.  GnuCOBOL truncates the quotient to the GIVING
      * field's decimal scale d and computes the remainder as
      * (dividend * 10^d mod divisor) / 10^d -- NOT the plain integer
      * remainder.  The quotient used for the remainder is the value
      * BEFORE overflow digit-truncation of the GIVING field.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. divideremtest.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 X            PIC 9(5).
       01 QF           PIC 9(2)V9.
       01 RM           PIC 9(3)V99.
       01 QI           PIC 9(5).
       01 RI           PIC 9(7).
       01 QD           PIC 9(5)V99.
       PROCEDURE DIVISION.
      * fractional GIVING scale: 2/3 -> Q=0.6, R=(20 mod 3)/10 = 0.2
           MOVE 2 TO X.
           DIVIDE X BY 3 GIVING QF REMAINDER RM.
           DISPLAY "1 Q=" QF " R=" RM.
      * 10/7 -> Q=1.4, R=(100 mod 7)/10 = 0.2
           MOVE 10 TO X.
           DIVIDE X BY 7 GIVING QF REMAINDER RM.
           DISPLAY "2 Q=" QF " R=" RM.
      * overflow GIVING field: Q stored as 32.2, but R uses 10132.2 -> 0
           MOVE 50661 TO X.
           DIVIDE X BY 5 GIVING QF REMAINDER RM.
           DISPLAY "3 Q=" QF " R=" RM.
      * GIVING and REMAINDER alias the same field: last store wins
           MOVE 1 TO X.
           DIVIDE X BY 3 GIVING RM REMAINDER RM.
           DISPLAY "4 R=" RM.
      * integer GIVING scale: plain integer remainder
           MOVE 7 TO X.
           DIVIDE X BY 2 GIVING QI REMAINDER RI.
           DISPLAY "5 Q=" QI " R=" RI.
           MOVE 50661 TO X.
           DIVIDE X BY 5 GIVING QI REMAINDER RI.
           DISPLAY "6 Q=" QI " R=" RI.
      * fractional remainder truncated away at integer R: 10/3 -> 0.01
           MOVE 10 TO X.
           DIVIDE X BY 3 GIVING QD REMAINDER RI.
           DISPLAY "7 Q=" QD " R=" RI.
      * GIVING aliases the dividend (fuzz seed 1085): the quotient
      * store must not clobber the dividend before the remainder is
      * computed.  60.30/8944: Q=0.00, R=(6030 mod 8944)/100=60.30
           MOVE 60.30 TO QD.
           DIVIDE QD BY 8944 GIVING QD REMAINDER RM.
           DISPLAY "8 Q=" QD " R=" RM.
      * integer-scale variant of the same aliasing
           MOVE 60 TO QI.
           DIVIDE QI BY 8944 GIVING QI REMAINDER RI.
           DISPLAY "9 Q=" QI " R=" RI.
           STOP RUN.
