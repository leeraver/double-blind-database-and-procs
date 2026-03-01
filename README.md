# Overview
This is a physical database for a company running multiple double-blind research studies in which patients are randomized.  The database, views, functions, and stored procedures are created in study-database-and-procedures.sql file, and CallsToStoredProcs.sql contains the queries to the database using the stored procedures.

![Randomization stored procedure](./readme-images/study-database-proc.webp "randomization stored procedure")

## Technology
SQL, Microsoft SQL Server Management Studio   

## Setup Instructions
To run this app, first install Microsoft SQL Server Management Studio.

Next, download the two .sql files from this repo.

Open SQL Server Management Studio and select or set up a test database. Name the database dbSQL1, or alternatively change the name at the top of the .sql files to the name of your database: "USE dbSQL1".

Open SQL Server Management Studio and select File > Open > File and select the study-database-and-procedures.sql file. If necessary, rename the database in the file to the name of your database environment.

Click the green Execute button at the top to run the script and create the database, views, and procedures.

Press Ctrl + R to clear any query results or popups.

Then select File > Open > File and select the CallsToStoredProcs.sql file. This will call the procedures we just created with the last file. If necessary, rename the database in the file to the name of your database environment. It's okay if red squigglys appear on the procedure names - they're just in a different file. Press Execute to screen, randomize, and withdraw patients.

![Calls to stored procedures](./readme-images/study-database-calls.webp "calls to stored procs")

## Running the Program
First execute the study-database-and-procedures.sql file to create the database and functions, views and stored procs.  

Then open and execute the CallsToStoredProcs.sql file.

This runs the screen procedure to add many patients to the database, randomizes them depending on which study they're in and assigns a treatment type and drug kit, and then withdraws some of them from the study for various reasons.

![randomization results](./readme-images/study-database-results.webp "randomization results")

## Design Documents
The study-database-design.vsdx file shows the design and relationships for the database.

## Takeaways
This project was quite challenging and I think reflected a real-world level of difficulty. I had to have a solid understanding of views, cursors, functions, transactions, and stored procedures to finish this project. The ramdomize patient procedure in particular was a beast. I had to break it up into four smaller procedures. I'm quite proud of it.