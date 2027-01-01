       IDENTIFICATION DIVISION.
       PROGRAM-ID. DIALOG.
      * A Windows program that calls a dialog routine. The runtime's
      * routines must still be found once the form routines are there.
      * Under the test script no dialog opens: the run stops, saying so.
       DATA DIVISION.
       WORKING-STORAGE SECTION.
       01  ANSWER          PIC 9.
       PROCEDURE DIVISION.
       MAIN-PARA.
           CALL "SP-MESSAGE" USING "Post them now?" "Posting"
               "OK-CANCEL" "QUESTION"
           MOVE RETURN-CODE TO ANSWER
           DISPLAY "ANSWER " ANSWER
           MOVE 0 TO RETURN-CODE
           STOP RUN.
