       IDENTIFICATION DIVISION.
       PROGRAM-ID. sizetest.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 SRC        PIC X(11) VALUE "AAAAAAAAAAB".
       01 DST        PIC X(5).
       01 S1         PIC X(12) VALUE "a-b-c-d-e ".
       01 U1         PIC X(3).
       01 U2         PIC X(3).
       01 TRC        PIC X(3).
       PROCEDURE DIVISION.
       MAIN.
           MOVE "TRUNCATED" TO TRC
           DISPLAY "trc=" TRC
           STRING SRC DELIMITED BY SIZE INTO DST
               ON SIZE ERROR
                   DISPLAY "ovf1"
               NOT ON SIZE ERROR
                   DISPLAY "ok1"
           END-STRING
           DISPLAY DST
           STRING "ab" DELIMITED BY SIZE "cd" DELIMITED BY SIZE INTO DST
               ON SIZE ERROR
                   DISPLAY "ovf1"
               NOT ON SIZE ERROR
                   DISPLAY "ok1"
           END-STRING
           DISPLAY DST
           UNSTRING S1 DELIMITED BY "-" INTO U1 U2
               ON SIZE ERROR
                   DISPLAY "uovf"
               NOT ON SIZE ERROR
                   DISPLAY "uok"
           END-UNSTRING
           DISPLAY U1 U2
           UNSTRING "q-r" DELIMITED BY "-" INTO U1 U2
               ON SIZE ERROR
                   DISPLAY "uovf"
               NOT ON SIZE ERROR
                   DISPLAY "uok"
           END-UNSTRING
           DISPLAY U1 U2
           STOP RUN.
