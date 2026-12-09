      * Division-boundary behavior (documented divergence vs GnuCOBOL).
      * GnuCOBOL evaluates in truncated high-precision DECIMAL arithmetic:
      * 50/97 = 0.515463917525773195... and 1/3 = 0.333... stay just BELOW
      * the exact rational, so 1/3*3 truncates to 0 and 50/97*485+555 to
      * 804.  cobol2rust evaluates in f64, whose rounding lands ON the
      * exact integer (1/3*3 = 1.0, (50/97)*485+555 = 805.0), so stores
      * truncate one higher.  Both are standard-conforming (division
      * precision is implementation-defined); this golden locks OUR
      * behavior.  Exact-boundary chains like these occurred in 1 of 800
      * differential-fuzz seeds (seed 763).  A full-parity fix would need
      * scaled-decimal (i128) arithmetic in codegen -- candidate M11.
       IDENTIFICATION DIVISION.
       PROGRAM-ID. divprec.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 R            PIC 9(4).
       PROCEDURE DIVISION.
      * exact rational 250: f64 product also below 250 -> match
           MOVE 0 TO R.
           COMPUTE R = 50 / 97 * 485.
           DISPLAY "T1 " R.
      * exact rational 1: GC 0, f64 rounds product to 1.0 -> 1
           COMPUTE R = 1 / 3 * 3.
           DISPLAY "T2 " R.
      * exact rational 805: GC 804 (decimal shortfall), f64 805.0 -> 805
           COMPUTE R = 50 / 97 * 485 + 555.
           DISPLAY "T3 " R.
      * exact rational 100: GC 99, f64 100.0 -> 100
           COMPUTE R = 100 / 7 * 7.
           DISPLAY "T6 " R.
      * exact rational 2: GC 1, f64 2.0 -> 2
           COMPUTE R = 2 / 3 * 3.
           DISPLAY "T7 " R.
      * 7/2 = 3.5 is exactly representable -> both compilers agree
           COMPUTE R = 7 / 2 * 2.
           DISPLAY "T8 " R.
      * plain integer-store truncation -> both agree
           COMPUTE R = 1 / 3.
           DISPLAY "T9 " R.
           STOP RUN.
