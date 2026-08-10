       IDENTIFICATION DIVISION.
       PROGRAM-ID. MERGEEX.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT IN-FILE-1 ASSIGN TO 'STUDENT1.DAT'.
           SELECT IN-FILE-2 ASSIGN TO 'STUDENT2.DAT'.
           SELECT OUT-FILE  ASSIGN TO 'STUDENTM.DAT'.
           SELECT WRK-FILE  ASSIGN TO 'MERGEWRK.TMP'.

       DATA DIVISION.
       FILE SECTION.
       FD  IN-FILE-1.
       01  REC-1.
           05  STU-ID-1      PIC 9(5).
           05  STU-NAME-1    PIC X(25).

       FD  IN-FILE-2.
       01  REC-2.
           05  STU-ID-2      PIC 9(5).
           05  STU-NAME-2    PIC X(25).

       FD  OUT-FILE.
       01  REC-OUT.
           05  STU-ID-O      PIC 9(5).
           05  STU-NAME-O    PIC X(25).

       SD  WRK-FILE.
       01  REC-WRK.
           05  STU-ID-W      PIC 9(5).
           05  STU-NAME-W    PIC X(25).

       WORKING-STORAGE SECTION.
       01  WS-EOF PIC X(1) VALUE 'N'.
           88  END-OF-FILE      VALUE 'Y'.

       PROCEDURE DIVISION.
       000-MAIN.

      *PERFORM READ-FILE.
       PERFORM MERGE-FILES.
       DISPLAY 'DONE'.
       STOP RUN.

       READ-FILE.
           OPEN INPUT IN-FILE-1.

           PERFORM UNTIL END-OF-FILE
               READ IN-FILE-1
                   AT END
                       SET END-OF-FILE TO TRUE
                   NOT AT END
                       DISPLAY "ID: " STU-ID-1 " Name: " STU-NAME-1
               END-READ
           END-PERFORM.

           CLOSE IN-FILE-1.

       MERGE-FILES.
       MERGE WRK-FILE
              ON ASCENDING KEY STU-ID-W
              USING IN-FILE-1 IN-FILE-2
              GIVING OUT-FILE.
               IF SORT-RETURN NOT = 0
              DISPLAY "Error during merge operation: " SORT-RETURN
          ELSE
              DISPLAY "Files merged successfully."
          END-IF.
