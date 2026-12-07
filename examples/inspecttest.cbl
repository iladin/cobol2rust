       IDENTIFICATION DIVISION.
       PROGRAM-ID. INSPECTTEST.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01 WS-TXT   PIC X(40) VALUE "a-b-c-d".
       01 WS-N     PIC 9(3) VALUE 0.
       PROCEDURE DIVISION.
       MAIN.
           INSPECT WS-TXT TALLYING WS-N FOR ALL "-".
           DISPLAY "tally=" WS-N
           INSPECT WS-TXT REPLACING ALL "-" BY "+".
           DISPLAY "txt=" WS-TXT
           INSPECT WS-TXT REPLACING FIRST "+" BY "*".
           DISPLAY "first=" WS-TXT
           STOP RUN.
