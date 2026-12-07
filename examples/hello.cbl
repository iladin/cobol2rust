      * hello.cbl -- the classic
       IDENTIFICATION DIVISION.
       PROGRAM-ID. HELLO.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       77 WS-MSG PIC X(20) VALUE "Hello, World!".
       PROCEDURE DIVISION.
       MAIN.
           DISPLAY WS-MSG
           STOP RUN.
