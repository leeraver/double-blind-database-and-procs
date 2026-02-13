-- --------------------------------------------------------------------------------
-- Name: Lee Raver
-- Class: Database Design and SQL 2 (112-400)
-- Abstract: Final Project Calls to Stored Procs
-- --------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------
-- Options
-- --------------------------------------------------------------------------------
USE dbSQL1;     -- Get out of the master database
SET NOCOUNT ON; -- Report only errors


-- --------------------------------------------------------------------------------
-- In the CallsToStoredProcs.sql script, you will have the following calls to your stored procs.
-- --------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------
-- a)	8 patients for each study for screening.
-- --------------------------------------------------------------------------------

DECLARE @intPatientID AS INTEGER = 0;
DECLARE @intVisitID AS INTEGER = 0;

-- intPatientID OUTPUT, intPatientNumber, intSiteID, dtmDOB, intGenterID, intWeight, intVisitID OUTPUT, dtmVisit, intVisitTypeID

-- Study 12345
--Patient 1
EXECUTE uspScreenPatient @intPatientID OUTPUT, 101001, 1, '1990-07-22', 2, 160, @intVisitID OUTPUT, '2025-10-10', 1

--Patient 2
EXECUTE uspScreenPatient @intPatientID OUTPUT, 101002, 1, '1998-02-10', 1, 140, @intVisitID OUTPUT, '2025-10-11', 1

--Patient 3
EXECUTE uspScreenPatient @intPatientID OUTPUT, 111001, 2, '1980-11-12', 2, 180, @intVisitID OUTPUT, '2025-10-10', 1

--Patient 4
EXECUTE uspScreenPatient @intPatientID OUTPUT, 111002, 2, '1975-06-08', 1, 150, @intVisitID OUTPUT, '2025-10-11', 1

--Patient 5
EXECUTE uspScreenPatient @intPatientID OUTPUT, 121001, 3, '2000-07-29', 2, 165, @intVisitID OUTPUT, '2025-10-10', 1

--Patient 6
EXECUTE uspScreenPatient @intPatientID OUTPUT, 121002, 3, '1990-08-02', 1, 120, @intVisitID OUTPUT, '2025-10-11', 1

--Patient 7
EXECUTE uspScreenPatient @intPatientID OUTPUT, 101003, 1, '1984-03-16', 1, 170, @intVisitID OUTPUT, '2025-10-15', 1

--Patient 8
EXECUTE uspScreenPatient @intPatientID OUTPUT, 111003, 2, '1992-10-25', 2, 210, @intVisitID OUTPUT, '2025-10-15', 1


-- Study 54321
--Patient 1
EXECUTE uspScreenPatient @intPatientID OUTPUT, 501001, 4, '1980-09-22', 2, 260, @intVisitID OUTPUT, '2025-10-10', 1

--Patient 2
EXECUTE uspScreenPatient @intPatientID OUTPUT, 501002, 4, '1991-05-13', 1, 160, @intVisitID OUTPUT, '2025-10-11', 1

--Patient 3
EXECUTE uspScreenPatient @intPatientID OUTPUT, 511001, 5, '1960-07-22', 2, 149, @intVisitID OUTPUT, '2025-10-10', 1

--Patient 4
EXECUTE uspScreenPatient @intPatientID OUTPUT, 511002, 5, '1997-03-21', 2, 165, @intVisitID OUTPUT, '2025-10-11', 1

--Patient 5
EXECUTE uspScreenPatient @intPatientID OUTPUT, 521001, 6, '2005-02-02', 1, 120, @intVisitID OUTPUT, '2025-10-10', 1

--Patient 6
EXECUTE uspScreenPatient @intPatientID OUTPUT, 521002, 6, '2002-08-22', 1, 145, @intVisitID OUTPUT, '2025-10-11', 1

--Patient 7
EXECUTE uspScreenPatient @intPatientID OUTPUT, 501003, 4, '1989-06-07', 2, 176, @intVisitID OUTPUT, '2025-10-15', 1

--Patient 8
EXECUTE uspScreenPatient @intPatientID OUTPUT, 511001, 5, '1979-04-30', 1, 150, @intVisitID OUTPUT, '2025-10-15', 1

--PRINT 'PatientID = ' + CONVERT(VARCHAR, @intPatientID) + 'VisitID = ' + CONVERT(VARCHAR, @intVisitID)

--SELECT * FROM TPatients
--SELECT * FROM TVisits


-- --------------------------------------------------------------------------------
-- b)	5 patients randomized for each study. (including assigning drug kit)
-- --------------------------------------------------------------------------------


--DECLARE @intVisitID AS INTEGER = 0;
DECLARE @dtmVisit AS DATETIME2;

-- intVisitID OUTPUT, intPatientID, dtmVisit OUTPUT, intVisitTypeID

-- Study 12345
-- Patient 1
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 1, @dtmVisit OUTPUT, 2

-- Patient 2
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 3, @dtmVisit OUTPUT, 2

-- Patient 3
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 5, @dtmVisit OUTPUT, 2

-- Patient 4
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 7, @dtmVisit OUTPUT, 2

-- Patient 5
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 8, @dtmVisit OUTPUT, 2

-- Study 54321
-- Patient 1
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 9, @dtmVisit OUTPUT, 2

-- Patient 2
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 11, @dtmVisit OUTPUT, 2

-- Patient 3
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 13, @dtmVisit OUTPUT, 2

-- Patient 4
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 14, @dtmVisit OUTPUT, 2

-- Patient 5
EXECUTE uspRandomizePatient @intVisitID OUTPUT, 15, @dtmVisit OUTPUT, 2

--PRINT 'VisitID = ' + CONVERT(VARCHAR, @intVisitID)


--SELECT * FROM TPatients
--SELECT * FROM TVisits

--SELECT * FROM TRandomCodes

--SELECT * FROM TDrugKits


-- --------------------------------------------------------------------------------
-- c)	4 patients (2 randomized and 2 not randomized patients) withdrawn from each study.
-- --------------------------------------------------------------------------------


--DECLARE @dtmVisit AS DATETIME2;
--DECLARE @intVisitID AS INTEGER = 0;

-- intVisitID OUTPUT, intPatientID, dtmVisit OUTPUT, intVisitTypeID, intWithdrawReasonID

-- Study 12345
-- Patient 1
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 1, @dtmVisit OUTPUT, 3, 6

-- Patient 2
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 3, @dtmVisit OUTPUT, 3, 2

-- Patient 3
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 4, @dtmVisit OUTPUT, 3, 1

-- Patient 4
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 6, @dtmVisit OUTPUT, 3, 4

-- Study 54321
-- Patient 1
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 9, @dtmVisit OUTPUT, 3, 6

-- Patient 2
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 12, @dtmVisit OUTPUT, 3, 5

-- Patient 3
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 13, @dtmVisit OUTPUT, 3, 3

-- Patient 4
EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 10, @dtmVisit OUTPUT, 3, 1

--SELECT * FROM v_Withdrawals


--------------------

SELECT
		 TP.intPatientID
		,TR.intRandomCodeID
		,TV.intVisitID
		,TR.intRandomCode
		,TR.strTreatment
		,TD.intDrugKitNumber
		,TD.strTreatment
		,TD.intSiteID		AS DrugSite
		,TP.intSiteID		AS PatSite
		,TS.intSiteNumber
		,TP.intPatientNumber
FROM
		 TPatients		AS TP
		,TVisits		AS TV
		,TRandomCodes		AS TR
		,TDrugKits		AS TD
		,TSites		AS TS

WHERE		TP.intPatientID	= TV.intPatientID
AND	TP.intRandomCodeID	= TR.intRandomCodeID
AND	TV.intVisitID		= TD.intVisitID
AND	TS.intSiteID		= TP.intSiteID
