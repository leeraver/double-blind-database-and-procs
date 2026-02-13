-- --------------------------------------------------------------------------------
-- Name: Lee Raver
-- Class: Database Design and SQL 2 (112-400)
-- Abstract: Final Project
-- --------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------
-- Options
-- --------------------------------------------------------------------------------
USE dbSQL1;     -- Get out of the master database
SET NOCOUNT ON; -- Report only errors

-- --------------------------------------------------------------------------------
--						Step #1.1
-- --------------------------------------------------------------------------------

-- Drop Procedure Statements

IF OBJECt_ID ('uspAddPatient')				IS NOT NULL DROP PROCEDURE uspAddPatient
IF OBJECt_ID ('uspScreenPatient')			IS NOT NULL DROP PROCEDURE uspScreenPatient
IF OBJECt_ID ('uspWithdrawPatient')			IS NOT NULL DROP PROCEDURE uspWithdrawPatient
IF OBJECt_ID ('uspAssignRandomCode12345')	IS NOT NULL DROP PROCEDURE uspAssignRandomCode12345
IF OBJECt_ID ('uspAssignDrugKit12345')		IS NOT NULL DROP PROCEDURE uspAssignDrugKit12345
IF OBJECt_ID ('uspAssignRandomCode54321')	IS NOT NULL DROP PROCEDURE uspAssignRandomCode54321
IF OBJECt_ID ('uspAssignDrugKit54321')		IS NOT NULL DROP PROCEDURE uspAssignDrugKit54321
IF OBJECt_ID ('uspRandomizePatient')		IS NOT NULL DROP PROCEDURE uspRandomizePatient


-- Drop Table Statements

IF OBJECt_ID ('TDrugKits')			IS NOT NULL DROP TABLE TDrugKits
IF OBJECt_ID ('TVisits')			IS NOT NULL DROP TABLE TVisits
IF OBJECt_ID ('TPatients')			IS NOT NULL DROP TABLE TPatients
IF OBJECt_ID ('TRandomCodes')		IS NOT NULL DROP TABLE TRandomCodes
IF OBJECt_ID ('TSites')				IS NOT NULL DROP TABLE TSites
IF OBJECt_ID ('TStudies')			IS NOT NULL DROP TABLE TStudies
IF OBJECt_ID ('TVisitTypes')		IS NOT NULL DROP TABLE TVisitTypes
IF OBJECt_ID ('TWithdrawReasons')	IS NOT NULL DROP TABLE TWithdrawReasons
IF OBJECt_ID ('TGenders')			IS NOT NULL DROP TABLE TGenders
IF OBJECt_ID ('TStates')			IS NOT NULL DROP TABLE TStates

-- Drop View Statements
-- I added a _ to distinguish them from your views

IF OBJECt_ID ('v_Patients')					IS NOT NULL DROP VIEW v_Patients
IF OBJECt_ID ('v_RandomizedPatients')		IS NOT NULL DROP VIEW v_RandomizedPatients
IF OBJECt_ID ('v_RandomView')				IS NOT NULL DROP VIEW v_RandomView
IF OBJECt_ID ('v_RandomCodesStudy12345')	IS NOT NULL DROP VIEW v_RandomCodesStudy12345
IF OBJECt_ID ('v_AvailableDrug12345')		IS NOT NULL DROP VIEW v_AvailableDrug12345
IF OBJECt_ID ('v_AvailableDrug54321')		IS NOT NULL DROP VIEW v_AvailableDrug54321
IF OBJECt_ID ('v_Withdrawals')				IS NOT NULL DROP VIEW v_Withdrawals
IF OBJECt_ID ('v_PlaceboPatients54321')		IS NOT NULL DROP VIEW v_PlaceboPatients54321
IF OBJECt_ID ('v_ActivePatients54321')		IS NOT NULL DROP VIEW v_ActivePatients54321
IF OBJECt_ID ('v_AvailableActive54321')		IS NOT NULL DROP VIEW v_AvailableActive54321
IF OBJECt_ID ('v_AvailablePlacebo54321')	IS NOT NULL DROP VIEW v_AvailablePlacebo54321


-- Drop Functions
IF OBJECt_ID ('fn_GetNextTreatment')		IS NOT NULL DROP FUNCTION fn_GetNextTreatment


-- --------------------------------------------------------------------------------
--	Step #1.2 : Create Table 
-- --------------------------------------------------------------------------------

CREATE TABLE TStates
(
	 intStateID			INTEGER				NOT NULL
	,strStateDesc		VARCHAR(255)		NOT NULL
	,CONSTRAINT TStates_PK PRIMARY KEY ( intStateID )
)

CREATE TABLE TGenders
(
	 intGenderID		INTEGER				NOT NULL
	,strGender			VARCHAR(255)		NOT NULL
	,CONSTRAINT TGenders_PK PRIMARY KEY ( intGenderID )
)

CREATE TABLE TWithdrawReasons
(
	 intWithdrawReasonID		INTEGER				NOT NULL
	,strWithdrawDesc			VARCHAR(255)		NOT NULL
	,CONSTRAINT TWithdrawReasons_PK PRIMARY KEY ( intWithdrawReasonID )
)

CREATE TABLE TVisitTypes
(
	 intVisitTypeID		INTEGER				NOT NULL
	,strVisitDesc		VARCHAR(255)		NOT NULL
	,CONSTRAINT TVisitTypes_PK PRIMARY KEY ( intVisitTypeID )
)

CREATE TABLE TStudies
(
	 intStudyID			INTEGER				NOT NULL
	,strStudyDesc		VARCHAR(255)		NOT NULL
	,CONSTRAINT TStudies_PK PRIMARY KEY ( intStudyID )
)

CREATE TABLE TSites
(
	 intSiteID			INTEGER				NOT NULL
	,intSiteNumber		INTEGER				NOT NULL
	,intStudyID			INTEGER				NOT NULL
	,strName			VARCHAR(255)		NOT NULL
	,strAddress			VARCHAR(255)		NOT NULL
	,strCity			VARCHAR(255)		NOT NULL
	,intStateID			INTEGER				NOT NULL
	,strZip				VARCHAR(255)		NOT NULL
	,strPhone			VARCHAR(255)		NOT NULL
	,CONSTRAINT TSites_PK PRIMARY KEY ( intSiteID )
)

CREATE TABLE TRandomCodes
(
	 intRandomCodeID		INTEGER			NOT NULL
	,intRandomCode			INTEGER			NOT NULL
	,intStudyID				INTEGER			NOT NULL
	,strTreatment			VARCHAR(1)		NOT NULL
	,blnAvailable			VARCHAR(1)		NOT NULL
	,CONSTRAINT TRandomCodes_PK PRIMARY KEY ( intRandomCodeID )
)

CREATE TABLE TPatients
(
	 intPatientID			INTEGER	IDENTITY	NOT NULL
	,intPatientNumber		INTEGER				NOT NULL
	,intSiteID				INTEGER				NOT NULL
	,dtmDOB					DATE				NOT NULL
	,intGenderID			INTEGER				NOT NULL
	,intWeight				INTEGER				NOT NULL
	,intRandomCodeID		INTEGER			
	,CONSTRAINT TPatients_PK PRIMARY KEY ( intPatientID )
)

CREATE TABLE TVisits
(
	 intVisitID				INTEGER	IDENTITY	NOT NULL
	,intPatientID			INTEGER				NOT NULL
	,dtmVisit				DATETIME2			NOT NULL
	,intVisitTypeID			INTEGER				NOT NULL
	,intWithdrawReasonID	INTEGER			
	,CONSTRAINT TVisits_PK PRIMARY KEY ( intVisitID )
)

CREATE TABLE TDrugKits
(
	 intDrugKitID			INTEGER			NOT NULL
	,intDrugKitNumber		INTEGER			NOT NULL
	,intSiteID				INTEGER			NOT NULL
	,strTreatment			VARCHAR(1)		NOT NULL
	,intVisitID				INTEGER			
	,CONSTRAINT TDrugKits_PK PRIMARY KEY ( intDrugKitID )
)


-- --------------------------------------------------------------------------------
--	Step #1.3 : Create relationships. Foreign Keys
-- --------------------------------------------------------------------------------
--		Child						Parent				Column
--      -----						------				---------
--	1	TSites						TStudies			intStudyID
--  2   TSites						TStates				intStateID
--  3   TRandomCodes				TStudies			intStudyID
--  4   TPatients					TSites				intSiteID
--  5   TPatients					TGenders			intGenderID
--  6   TPatients					TRandomCodes		intRandomCodeID
--  7   TVisits						TPatients			intPatientID
--  8   TVisits						TVisitTypes			intVisitTypeID
--  9   TVisits						TWithdrawReasons	intWithdrawReasonID
--  10  TDrugKits					TSites				intSiteID
--  11  TDrugKits					TVisits				intVisitID

--ALTER TABLE <Child Table> ADD CONSTRAINT <Child Table>_<Parent Table>_FK1
--FOREIGN KEY ( <Child column> ) REFERENCES <Parent Table> ( <Parent column> )

-- 1
ALTER TABLE TSites ADD CONSTRAINT TSites_TStudies_FK1
FOREIGN KEY ( intStudyID ) REFERENCES TStudies ( intStudyID )

-- 2
ALTER TABLE TSites ADD CONSTRAINT TSites_TStates_FK1
FOREIGN KEY ( intStateID ) REFERENCES TStates ( intStateID )

-- 3
ALTER TABLE TRandomCodes ADD CONSTRAINT TRandomCodes_TStudies_FK1
FOREIGN KEY ( intStudyID ) REFERENCES TStudies ( intStudyID )

-- 4
ALTER TABLE TPatients ADD CONSTRAINT TPatients_TSites_FK1
FOREIGN KEY ( intSiteID ) REFERENCES TSites ( intSiteID )

-- 5
ALTER TABLE TPatients ADD CONSTRAINT TPatients_TGenders_FK1
FOREIGN KEY ( intGenderID ) REFERENCES TGenders ( intGenderID )

-- 6
ALTER TABLE TPatients ADD CONSTRAINT TPatients_TRandomCodes_FK1
FOREIGN KEY ( intRandomCodeID ) REFERENCES TRandomCodes ( intRandomCodeID )

-- 7
ALTER TABLE TVisits ADD CONSTRAINT TVisits_TPatients_FK1
FOREIGN KEY ( intPatientID ) REFERENCES TPatients ( intPatientID )

-- 8
ALTER TABLE TVisits ADD CONSTRAINT TVisits_TVisitTypes_FK1
FOREIGN KEY ( intVisitTypeID ) REFERENCES TVisitTypes ( intVisitTypeID )

-- 9
ALTER TABLE TVisits ADD CONSTRAINT TVisits_TWithdrawReasons_FK1
FOREIGN KEY ( intWithdrawReasonID ) REFERENCES TWithdrawReasons ( intWithdrawReasonID )

-- 10
ALTER TABLE TDrugKits ADD CONSTRAINT TDrugKits_TSites_FK1
FOREIGN KEY ( intSiteID ) REFERENCES TSites ( intSiteID )

-- 11
ALTER TABLE TDrugKits ADD CONSTRAINT TDrugKits_TVisits_FK1
FOREIGN KEY ( intVisitID ) REFERENCES TVisits ( intVisitID )

-- --------------------------------------------------------------------------------
--	Step #1.4: Add Data - INSERTS
-- --------------------------------------------------------------------------------

INSERT INTO TStates ( intStateID, strStateDesc )
VALUES				 (1, 'Ohio')
					,(2, 'Kentucky')
					,(3, 'Indiana')
					,(4, 'New Jersey')
					,(5, 'Virginia')
					,(6, 'Georgia')
					,(7, 'Iowa')

INSERT INTO TGenders	( intGenderID, strGender )
VALUES				 (1, 'Female')
					,(2, 'Male')

INSERT INTO TWithdrawReasons ( intWithdrawReasonID, strWithdrawDesc )
VALUES				 (1, 'Patient withdrew consent')
					,(2, 'Adverse event')
					,(3, 'Health issue-related to study')
					,(4, 'Health issue-unrelated to study')
					,(5, 'Personal reason')
					,(6, 'Completed the study')

INSERT INTO TVisitTypes ( intVisitTypeID, strVisitDesc )
VALUES				 (1, 'Screening')
					,(2, 'Randomization')
					,(3, 'Withdrawal')

INSERT INTO TStudies ( intStudyID, strStudyDesc )
VALUES				 (1, 'Study 12345')
					,(2, 'Study 54321')

INSERT INTO TSites ( intSiteID, intSiteNumber, intStudyID, strName, strAddress, strCity, intStateID, strZip, strPhone )
VALUES				 (1, 101, 1, 'Dr. Stan Heinrich', '123 E. Main St', 'Atlanta', 6, '25869', '1234567890')
					,(2, 111, 1, 'Mercy Hospital', '3456 Elmhurst Rd.', 'Secaucus', 4, '32659', '5013629564')
					,(3, 121, 1, 'St. Elizabeth Hospital', '976 Jackson Way', 'Ft. Thomas', 2, '41258', '3026521478')
					,(4, 501, 2, 'Dr. Robert Adler', '9087 W. Maple Ave.', 'Cedar Rapids', 7, '42365', '6149652574')
					,(5, 511, 2, 'Dr. Tim Schmitz', '4539 Helena Run', 'Mason', 1, '45040', '5136987462')
					,(6, 521, 2, 'Dr. Lawrence Snell', '9201 NW. Washington Blvd.', 'Bristol', 5, '20163', '3876510249')

INSERT INTO TRandomCodes ( intRandomCodeID, intRandomCode, intStudyID, strTreatment, blnAvailable )
VALUES				 (1, 1000, 1, 'A', 'T')
					,(2, 1001, 1, 'P', 'T')
					,(3, 1002, 1, 'A', 'T')
					,(4, 1003, 1, 'P', 'T')
					,(5, 1004, 1, 'P', 'T')
					,(6, 1005, 1, 'A', 'T')
					,(7, 1006, 1, 'A', 'T')
					,(8, 1007, 1, 'P', 'T')
					,(9, 1008, 1, 'A', 'T')
					,(10, 1009, 1, 'P', 'T')
					,(11, 1010, 1, 'P', 'T')
					,(12, 1011, 1, 'A', 'T')
					,(13, 1012, 1, 'P', 'T')
					,(14, 1013, 1, 'A', 'T')
					,(15, 1014, 1, 'A', 'T')
					,(16, 1015, 1, 'A', 'T')
					,(17, 1016, 1, 'P', 'T')
					,(18, 1017, 1, 'P', 'T')
					,(19, 1018, 1, 'A', 'T')
					,(20, 1019, 1, 'P', 'T')

					,(21, 5000, 2, 'A', 'T')
					,(22, 5001, 2, 'A', 'T')
					,(23, 5002, 2, 'A', 'T')
					,(24, 5003, 2, 'A', 'T')
					,(25, 5004, 2, 'A', 'T')
					,(26, 5005, 2, 'A', 'T')
					,(27, 5006, 2, 'A', 'T')
					,(28, 5007, 2, 'A', 'T')
					,(29, 5008, 2, 'A', 'T')
					,(30, 5009, 2, 'A', 'T')
					,(31, 5010, 2, 'P', 'T')
					,(32, 5011, 2, 'P', 'T')
					,(33, 5012, 2, 'P', 'T')
					,(34, 5013, 2, 'P', 'T')
					,(35, 5014, 2, 'P', 'T')
					,(36, 5015, 2, 'P', 'T')
					,(37, 5016, 2, 'P', 'T')
					,(38, 5017, 2, 'P', 'T')
					,(39, 5018, 2, 'P', 'T')
					,(40, 5019, 2, 'P', 'T')

--INSERT INTO TPatients ( intPatientID, intPatientNumber, intSiteID, dtmDOB, intGenderID, intWeight, intRandomCodeID ) -- For testing only
--VALUES				 (1, 101001, 1, '1990-07-22', 2, 160, 1)
--					,(2, 111001, 2, '1995-08-23', 1, 120, 2)
--					,(3, 121001, 3, '1996-09-24', 1, 130, 3)
--					,(4, 501001, 4, '1997-10-25', 2, 199, 21)
--					,(5, 511001, 5, '1998-11-26', 2, 170, 31)
--					,(6, 521001, 6, '1999-12-27', 1, 150, NULL)

--INSERT INTO TVisits ( intVisitID, intPatientID, dtmVisit, intVisitTypeID, intWithdrawReasonID ) -- For testing only
--VALUES				 (1, 1, '2025-10-10', 1, NULL)
--					,(2, 1, '2025-10-20', 2, NULL)
--					,(3, 1, '2025-10-30', 3, 6)
--					,(4, 2, '2025-10-11', 1, NULL)
--					,(5, 2, '2025-10-21', 2, NULL)
--					,(6, 3, '2025-10-12', 1, NULL)
--					,(7, 3, '2025-10-22', 2, NULL)
--					,(8, 4, '2025-10-13', 1, NULL)
--					,(9, 4, '2025-10-23', 2, NULL)
--					,(10, 5, '2025-10-14', 1, NULL)
--					,(11, 5, '2025-10-24', 2, NULL)
--					,(12, 6, '2025-10-15', 1, NULL)

INSERT INTO TDrugKits ( intDrugKitID, intDrugKitNumber, intSiteID, strTreatment )
VALUES				 (1, 10000, 1, 'A')
					,(2, 10001, 1, 'A')
					,(3, 10002, 1, 'A')
					,(4, 10003, 1, 'P')
					,(5, 10004, 1, 'P')
					,(6, 10005, 1, 'P')
					,(7, 10006, 2, 'A')
					,(8, 10007, 2, 'A')
					,(9, 10008, 2, 'A')
					,(10, 10009, 2, 'P')
					,(11, 10010, 2, 'P')
					,(12, 10011, 2, 'P')
					,(13, 10012, 3, 'A')
					,(14, 10013, 3, 'A')
					,(15, 10014, 3, 'A')
					,(16, 10015, 3, 'P')
					,(17, 10016, 3, 'P')
					,(18, 10017, 3, 'P')
					,(19, 10018, 4, 'A')
					,(20, 10019, 4, 'A')
					,(21, 10020, 4, 'A')
					,(22, 10021, 4, 'P')
					,(23, 10022, 4, 'P')
					,(24, 10023, 4, 'P')
					,(25, 10024, 5, 'A')
					,(26, 10025, 5, 'A')
					,(27, 10026, 5, 'A')
					,(28, 10027, 5, 'P')
					,(29, 10028, 5, 'P')
					,(30, 10029, 5, 'P')
					,(31, 10030, 6, 'A')
					,(32, 10031, 6, 'A')
					,(33, 10032, 6, 'A')
					,(34, 10033, 6, 'P')
					,(35, 10034, 6, 'P')
					,(36, 10035, 6, 'P')







--------------------
--SELECT
--		 TP.intPatientID
--		,TR.intRandomCodeID
--		,TV.intVisitID
--		,TR.intRandomCode
--		,TR.strTreatment
--		,TD.intDrugKitNumber
--		,TD.strTreatment
--		,TD.intSiteID		AS DrugSite
--		,TP.intSiteID		AS PatSite
--		,TS.intSiteNumber
--		,TP.intPatientNumber
--FROM
--		 TPatients		AS TP
--		,TVisits		AS TV
--		,TRandomCodes		AS TR
--		,TDrugKits		AS TD
--		,TSites		AS TS

--WHERE		TP.intPatientID	= TV.intPatientID
--AND	TP.intRandomCodeID	= TR.intRandomCodeID
--AND	TV.intVisitID		= TD.intVisitID
--AND	TS.intSiteID		= TP.intSiteID







-- --------------------------------------------------------------------------------
-- Step #2.	Create the view that will show all patients at all sites for both studies. You can do this together or 1 view for each study.
-- --------------------------------------------------------------------------------

GO

CREATE VIEW v_Patients
AS
SELECT
	 TSTU.intStudyID, TSTU.strStudyDesc
	,TSI.intSiteID, TSI.strName
	,TP.intPatientID, TP.intPatientNumber, TP.dtmDOB, TG.strGender, TP.intWeight, TP.intRandomCodeID

FROM TPatients AS TP JOIN TSites AS TSI
		ON TP.intSiteID = TSI.intSiteID

		JOIN TStudies AS TSTU
		ON TSTU.intStudyID = TSI.intStudyID

		JOIN TGenders AS TG
		ON TG.intGenderID = TP.intGenderID

GO

--SELECT * FROM v_Patients



-- --------------------------------------------------------------------------------
-- Step #3.	Create the view that will show all randomized patients, their site and their treatment for both studies. You can do this together or 1 view for each study.
-- --------------------------------------------------------------------------------

GO

CREATE VIEW v_RandomizedPatients
AS
SELECT
	 TSTU.intStudyID, TSTU.strStudyDesc
	,TSI.intSiteID, TSI.strName
	,TP.intPatientID, TP.intPatientNumber
	,TR.intRandomCodeID, TR.intRandomCode, TR.strTreatment

FROM TPatients AS TP JOIN TSites AS TSI
		ON TP.intSiteID = TSI.intSiteID

		JOIN TStudies AS TSTU
		ON TSTU.intStudyID = TSI.intStudyID

		JOIN TRandomCodes AS TR
		ON TR.intRandomCodeID = TP.intRandomCodeID

GO

--SELECT * FROM v_RandomizedPatients


-- --------------------------------------------------------------------------------
-- Step #4.	Create the view that will show the next available random codes (MIN) for both studies. 
--			This should be 2 separate views as the first study only gets the next ID and the second study needs the next ID for each treatment.
-- --------------------------------------------------------------------------------

-- Study 12345
GO

CREATE FUNCTION fn_GetNextTreatment
			(@intStudyID int)
RETURNS INTEGER
AS
BEGIN
	DECLARE @RandomCode INTEGER
	SELECT @RandomCode = MIN(intRandomCode)
	FROM TRandomCodes
	WHERE intStudyID = @intStudyID
			and blnAvailable = 'T'
	RETURN @RandomCode;
END

GO


CREATE VIEW v_RandomCodesStudy12345
AS
SELECT
	 intRandomCodeID
	,intRandomCode
	,intStudyID
	,strTreatment
	,blnAvailable

FROM TRandomCodes

WHERE
	intRandomCode = dbo.fn_GetNextTreatment(intStudyID)

GO


--SELECT * FROM v_RandomCodesStudy12345

--SELECT dbo.fn_GetNextTreatment(1)





-- Study 54321
GO

CREATE VIEW v_RandomView
AS
SELECT RAND() AS RandomValue

GO

--SELECT dbo.fn_GetNextTreatment(1)

--SELECT * FROM v_RandomView


CREATE VIEW v_PlaceboPatients54321
AS
SELECT
	 TR.intRandomCodeID
	,TR.intRandomCode
	,TR.intStudyID
	,TR.strTreatment
	,TR.blnAvailable
	,TP.intPatientID
	,TP.intSiteID

FROM TRandomCodes AS TR JOIN TPatients AS TP
		ON TR.intRandomCodeID = TP.intRandomCodeID

WHERE
	TR.intStudyID = 2
	and TR.strTreatment = 'P'
	and TP.intRandomCodeID IS NOT NULL

GO



--SELECT * FROM v_PlaceboPatients54321




CREATE VIEW v_ActivePatients54321
AS
SELECT
	 TR.intRandomCodeID
	,TR.intRandomCode
	,TR.intStudyID
	,TR.strTreatment
	,TR.blnAvailable
	,TP.intPatientID
	,TP.intSiteID

FROM TRandomCodes AS TR JOIN TPatients AS TP
		ON TR.intRandomCodeID = TP.intRandomCodeID

WHERE
	TR.intStudyID = 2
	and TR.strTreatment = 'A'
	and TP.intRandomCodeID IS NOT NULL

GO


--SELECT * FROM v_ActivePatients54321




CREATE VIEW v_AvailableActive54321
AS
SELECT
	 intRandomCodeID
	,intRandomCode
	,intStudyID
	,strTreatment
	,blnAvailable
	
FROM TRandomCodes

WHERE
	intStudyID = 2
	and strTreatment = 'A'
	and blnAvailable = 'T'

GO



--SELECT * FROM v_AvailableActive54321




CREATE VIEW v_AvailablePlacebo54321
AS
SELECT
	 intRandomCodeID
	,intRandomCode
	,intStudyID
	,strTreatment
	,blnAvailable
	
FROM TRandomCodes

WHERE
	intStudyID = 2
	and strTreatment = 'P'
	and blnAvailable = 'T'

GO




--SELECT * FROM v_AvailablePlacebo54321







-- --------------------------------------------------------------------------------
-- Step #5.	Create the view that will show all available drug at all sites for both studies. You can do this together or 1 view for each study.
-- --------------------------------------------------------------------------------

GO

CREATE VIEW v_AvailableDrug12345
AS
SELECT
	 TD.intDrugKitID
	,TD.intDrugKitNumber
	,TD.intSiteID
	,TD.strTreatment
	,TD.intVisitID

FROM TDrugKits AS TD JOIN TSites AS TS
		ON TD.intSiteID = TS.intSiteID

		JOIN TStudies AS TSTU
		ON TSTU.intStudyID = TS.intStudyID

WHERE intVisitID IS NULL
		and TSTU.intStudyID = 1

GO

--SELECT * FROM v_AvailableDrug12345

--SELECT * FROM TDrugKits

GO

CREATE VIEW v_AvailableDrug54321
AS
SELECT
	 TD.intDrugKitID
	,TD.intDrugKitNumber
	,TD.intSiteID
	,TD.strTreatment
	,TD.intVisitID

FROM TDrugKits AS TD JOIN TSites AS TS
		ON TD.intSiteID = TS.intSiteID

		JOIN TStudies AS TSTU
		ON TSTU.intStudyID = TS.intStudyID

WHERE intVisitID IS NULL
		and TSTU.intStudyID = 2

GO

--SELECT * FROM v_AvailableDrug54321




-- --------------------------------------------------------------------------------
-- Step #6.	Create the view that will show all withdrawn patients, their site, withdrawal date and withdrawal reason for both studies.
-- --------------------------------------------------------------------------------

GO

CREATE VIEW v_Withdrawals
AS
SELECT
	 TSTU.intStudyID
	,TP.intPatientID, TP.intPatientNumber
	,TS.intSiteID, TS.intSiteNumber
	,TV.dtmVisit, TW.strWithdrawDesc
FROM
	TPatients AS TP JOIN TSites AS TS
	ON TP.intSiteID = TS.intSiteID

	JOIN TStudies AS TSTU
	ON TSTU.intStudyID = TS.intStudyID

	JOIN TVisits AS TV
	ON TP.intPatientID = TV.intPatientID

	JOIN TVisitTypes AS TVT
	ON TVT.intVisitTypeID = TV.intVisitTypeID

	JOIN TWithdrawReasons AS TW
	ON TW.intWithdrawReasonID = TV.intWithdrawReasonID

WHERE TV.intVisitTypeID = 3

GO

--SELECT * FROM v_Withdrawals




-- --------------------------------------------------------------------------------
-- Step #7.	Create other views and functions as needed. Put as much as possible into views and functions so you are pulling from them instead of from tables.
-- --------------------------------------------------------------------------------

-- Above, in step #4


-- --------------------------------------------------------------------------------
-- Step #8.	Create the stored procedure(s) that will screen a patient for both studies. You can do this together or 1 for each study.
-- --------------------------------------------------------------------------------

GO

CREATE PROCEDURE uspAddPatient
			 @intPatientID			AS	INTEGER OUTPUT
			,@intPatientNumber		AS	INTEGER
			,@intSiteID				AS	INTEGER
			,@dtmDOB				AS	DATE
			,@intGenderID			AS	INTEGER
			,@intWeight				AS	INTEGER
			
AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION
	
	SELECT @intPatientID = MAX(intPatientID)
	FROM TPatients

	INSERT INTO TPatients ( intPatientNumber, intSiteID, dtmDOB, intGenderID, intWeight )
	VALUES ( @intPatientNumber, @intSiteID, @dtmDOB, @intGenderID, @intWeight )

COMMIT TRANSACTION

GO


CREATE PROCEDURE uspScreenPatient
			 @intPatientID			AS	INTEGER OUTPUT
			,@intPatientNumber		AS	INTEGER
			,@intSiteID				AS	INTEGER
			,@dtmDOB				AS	DATE
			,@intGenderID			AS	INTEGER
			,@intWeight				AS	INTEGER
			,@intVisitID			AS	INTEGER	OUTPUT
			,@dtmVisit				AS	DATETIME2
			,@intVisitTypeID		AS	INTEGER
			
AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION

	EXECUTE uspAddPatient @intPatientID OUTPUT, @intPatientNumber, @intSiteID, @dtmDOB, @intGenderID, @intWeight

	SELECT @intVisitID = MAX(intVisitID)
	FROM TVisits

	INSERT INTO TVisits ( intPatientID, dtmVisit, intVisitTypeID )
	VALUES ( @@IDENTITY, @dtmVisit, @intVisitTypeID )

COMMIT TRANSACTION

GO


--DECLARE @intPatientID AS INTEGER = 0;
--DECLARE @intVisitID AS INTEGER = 0;
--EXECUTE uspScreenPatient @intPatientID OUTPUT, 101001, 1, '1990-07-22', 2, 160, @intVisitID OUTPUT, '2025-10-10', 1
--PRINT 'PatientID = ' + CONVERT(VARCHAR, @intPatientID) + 'VisitID = ' + CONVERT(VARCHAR, @intVisitID)

--DECLARE @intPatientID AS INTEGER = 0;
--EXECUTE uspAddPatient @intPatientID OUTPUT, 101001, 1, '1990-07-22', 2, 160

--SELECT * FROM TPatients
--SELECT * FROM TVisits





-- --------------------------------------------------------------------------------
-- Step #9.	Create the stored procedure(s) that will withdraw a patient for both studies. 
--			You can do this together or 1 for each study. Remember a patient can go from Screening Visit to 
--			Withdrawal without being randomized. This will be up to the Doctor. Your code just has to be able to do it.
-- --------------------------------------------------------------------------------

GO

CREATE PROCEDURE uspWithdrawPatient
			 @intVisitID			AS	INTEGER	OUTPUT
			,@intPatientID			AS	INTEGER
			,@dtmVisit				AS	DATETIME2 OUTPUT
			,@intVisitTypeID		AS	INTEGER
			,@intWithdrawReasonID	AS	INTEGER
			
AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION

	SET @dtmVisit = GETDATE()

	DECLARE @previousVisit AS DATETIME2
	BEGIN
		DECLARE PreviousVisit CURSOR LOCAL FOR
		SELECT dtmVisit FROM TVisits
		WHERE intPatientID = @intPatientID

		OPEN PreviousVisit

		FETCH FROM PreviousVisit
		INTO @previousVisit

		CLOSE PreviousVisit
	END

	IF @dtmVisit > @previousVisit
		BEGIN
			SELECT @intVisitID = MAX(intVisitID)
			FROM TVisits

			INSERT INTO TVisits ( intPatientID, dtmVisit, intVisitTypeID, intWithdrawReasonID )
			VALUES ( @intPatientID, @dtmVisit, @intVisitTypeID, @intWithdrawReasonID )
		END

COMMIT TRANSACTION

GO


--DECLARE @dtmVisit AS DATETIME2;
--DECLARE @intVisitID AS INTEGER = 0;
--EXECUTE uspWithdrawPatient @intVisitID OUTPUT, 1, @dtmVisit OUTPUT, 3, 6

--SELECT * FROM TPatients
--SELECT * FROM TVisits



-- --------------------------------------------------------------------------------
-- Step #10.	Create the stored procedure(s) that will randomize a patient for both studies. You can do this together or 1 for each study.
--				1.	This will include a stored procedure for obtaining a random code as well as a drug kit. 
-- --------------------------------------------------------------------------------

GO

CREATE PROCEDURE uspAssignRandomCode12345
			 @intStudyID			AS	INTEGER
			,@intPatientID			AS	INTEGER
			,@strTreatment			AS	VARCHAR(1) OUTPUT

AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION

	DECLARE @intRandomCodeID	AS INTEGER

	BEGIN -- Assign random code
		DECLARE RandomCode12345 CURSOR LOCAL FOR
		SELECT intRandomCodeID, strTreatment
		FROM v_RandomCodesStudy12345
		WHERE intStudyID = @intStudyID

		OPEN RandomCode12345

		FETCH FROM RandomCode12345
		INTO @intRandomCodeID, @strTreatment

		CLOSE RandomCode12345
	END

	BEGIN
		UPDATE TPatients
		SET intRandomCodeID = @intRandomCodeID
		WHERE intPatientID = @intPatientID
	END

	BEGIN
		UPDATE TRandomCodes
		SET blnAvailable = 'F'
		WHERE intRandomCodeID = @intRandomCodeID
	END

COMMIT TRANSACTION

GO



CREATE PROCEDURE uspAssignDrugKit12345
			 @intSiteID				AS	INTEGER
			,@strTreatment			AS	VARCHAR(1)
			,@intVisitID			AS	INTEGER
AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION

	DECLARE @intDrugKitID		AS INTEGER

	BEGIN -- Assign Drug Kit
		DECLARE MinDrugKit CURSOR LOCAL FOR
		SELECT TOP (1) intDrugKitID
		FROM v_AvailableDrug12345
		WHERE intSiteID = @intSiteID
				and strTreatment = @strTreatment
		ORDER BY intDrugKitID

		OPEN MinDrugKit

		FETCH FROM MinDrugKit
		INTO @intDrugKitID

		CLOSE MinDrugKit
	END

	BEGIN
		UPDATE TDrugKits
		SET intVisitID = @intVisitID
		WHERE intDrugKitID = @intDrugKitID
	END

COMMIT TRANSACTION

GO



CREATE PROCEDURE uspAssignRandomCode54321
			 @intPatientID			AS	INTEGER
			,@strTreatment			AS	VARCHAR(1) OUTPUT

AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION

	DECLARE @activeCount	AS INTEGER
	DECLARE @placeboCount	AS INTEGER
	DECLARE @minPlaceboCode	AS INTEGER
	DECLARE @minActiveCode	AS INTEGER
	DECLARE @rand			AS FLOAT

	DECLARE @intRandomCodeID	AS INTEGER

	BEGIN -- Find current active and placebo patient counts
		SET @activeCount = (SELECT COUNT(intPatientID) FROM v_ActivePatients54321)

		SET @placeboCount = (SELECT COUNT(intPatientID) FROM v_PlaceboPatients54321)
	END

	BEGIN -- Find smallest placebo code in 54321
		DECLARE MinPlaceboCode CURSOR LOCAL FOR
		SELECT TOP (1) intRandomCodeID
		FROM v_AvailablePlacebo54321

		OPEN MinPlaceboCode

		FETCH FROM MinPlaceboCode
		INTO @minPlaceboCode

		CLOSE MinPlaceboCode
	END

	BEGIN -- Find smallest active code in 54321
		DECLARE MinActiveCode CURSOR LOCAL FOR
		SELECT TOP (1) intRandomCodeID
		FROM v_AvailableActive54321

		OPEN MinActiveCode

		FETCH FROM MinActiveCode
		INTO @minActiveCode

		CLOSE MinActiveCode
	END

	SET @rand = (SELECT RandomValue FROM v_RandomView)

	-- Assign Random Code to Patient
	IF @activeCount >= (@placeboCount + 2)
		BEGIN
			BEGIN
				UPDATE TPatients
				SET intRandomCodeID = @minPlaceboCode
				WHERE intPatientID = @intPatientID
			END
			BEGIN
				UPDATE TRandomCodes
				SET blnAvailable = 'F'
				WHERE intRandomCodeID = @minPlaceboCode
			END
			BEGIN
				SET @strTreatment = 'P'
			END
		END
	ELSE IF @placeboCount >= (@activeCount + 2)
		BEGIN
			BEGIN
				UPDATE TPatients
				SET intRandomCodeID = @minActiveCode
				WHERE intPatientID = @intPatientID
			END
			BEGIN
				UPDATE TRandomCodes
				SET blnAvailable = 'F'
				WHERE intRandomCodeID = @minActiveCode
			END
			BEGIN
				SET @strTreatment = 'A'
			END
		END
	ELSE IF @rand <= 0.5		-- Random, Assign Placebo
		BEGIN
			BEGIN
				UPDATE TPatients
				SET intRandomCodeID = @minPlaceboCode
				WHERE intPatientID = @intPatientID
			END
			BEGIN
				UPDATE TRandomCodes
				SET blnAvailable = 'F'
				WHERE intRandomCodeID = @minPlaceboCode
			END
			BEGIN
				SET @strTreatment = 'P'
			END
		END
	ELSE IF @rand > 0.5		--Random, Assign Active
		BEGIN
			BEGIN
				UPDATE TPatients
				SET intRandomCodeID = @minActiveCode
				WHERE intPatientID = @intPatientID
			END
			BEGIN
				UPDATE TRandomCodes
				SET blnAvailable = 'F'
				WHERE intRandomCodeID = @minActiveCode
			END
			BEGIN
				SET @strTreatment = 'A'
			END
		END

COMMIT TRANSACTION

GO



CREATE PROCEDURE uspAssignDrugKit54321
			 @intSiteID				AS	INTEGER
			,@strTreatment			AS	VARCHAR(1)
			,@intVisitID			AS	INTEGER
AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION

	DECLARE @intDrugKitID		AS INTEGER

	BEGIN -- Assign 54321 drug kit based on site, treatment
		DECLARE MinDrugKit CURSOR LOCAL FOR
		SELECT TOP (1) intDrugKitID
		FROM v_AvailableDrug54321
		WHERE intSiteID = @intSiteID
				and strTreatment = @strTreatment
		ORDER BY intDrugKitID

		OPEN MinDrugKit

		FETCH FROM MinDrugKit
		INTO @intDrugKitID

		CLOSE MinDrugKit
	END

	BEGIN
		UPDATE TDrugKits
		SET intVisitID = @intVisitID
		WHERE intDrugKitID = @intDrugKitID
	END

COMMIT TRANSACTION

GO




CREATE PROCEDURE uspRandomizePatient
			 @intVisitID			AS	INTEGER	OUTPUT
			,@intPatientID			AS	INTEGER
			,@dtmVisit				AS	DATETIME2 OUTPUT
			,@intVisitTypeID		AS	INTEGER
			
AS
SET NOCOUNT ON		-- Report only errors
SET XACT_ABORT ON	-- Terminate and rollback entire transaction on error

BEGIN TRANSACTION

	SET @dtmVisit = GETDATE()

	-- Get previous visit date
	DECLARE @previousVisit AS DATETIME2
	BEGIN
		DECLARE PreviousVisit CURSOR LOCAL FOR
		SELECT dtmVisit FROM TVisits
		WHERE intPatientID = @intPatientID

		OPEN PreviousVisit

		FETCH FROM PreviousVisit
		INTO @previousVisit

		CLOSE PreviousVisit
	END

	DECLARE @intSiteID			AS INTEGER
	DECLARE @intStudyID			AS INTEGER
	DECLARE @strTreatment		AS VARCHAR(1)
	DECLARE @intNewVisitID		AS INTEGER

	-- Ensure current visit is after previous visit
	IF @dtmVisit > @previousVisit
		BEGIN
			BEGIN
				DECLARE PatientSiteStudy CURSOR LOCAL FOR
				SELECT intSiteID, intStudyID
				FROM v_Patients
				WHERE intPatientID = @intPatientID

				OPEN PatientSiteStudy

				FETCH FROM PatientSiteStudy
				INTO @intSiteID, @intStudyID

				CLOSE PatientSiteStudy
			END

			IF @intStudyID = 1 -- Study 12345
				BEGIN
					BEGIN -- Create Visit
						SELECT @intVisitID = MAX(intVisitID)
						FROM TVisits

						INSERT INTO TVisits ( intPatientID, dtmVisit, intVisitTypeID )
						VALUES ( @intPatientID, @dtmVisit, @intVisitTypeID )

						SET @intNewVisitID = SCOPE_IDENTITY()
					END

					EXECUTE uspAssignRandomCode12345 @intStudyID, @intPatientID, @strTreatment OUTPUT

					EXECUTE uspAssignDrugKit12345 @intSiteID, @strTreatment, @intNewVisitID

				END


			IF @intStudyID = 2 -- Study 54321
				BEGIN
					BEGIN -- Create Visit
						SELECT @intVisitID = MAX(intVisitID)
						FROM TVisits

						INSERT INTO TVisits ( intPatientID, dtmVisit, intVisitTypeID )
						VALUES ( @intPatientID, @dtmVisit, @intVisitTypeID )

						SET @intNewVisitID = SCOPE_IDENTITY()
					END

					EXECUTE uspAssignRandomCode54321 @intPatientID, @strTreatment OUTPUT

					EXECUTE uspAssignDrugKit54321 @intSiteID, @strTreatment, @intNewVisitID

				END
		END

COMMIT TRANSACTION

GO


--DECLARE @intVisitID AS INTEGER = 0;
--DECLARE @dtmVisit AS DATETIME2;
--EXECUTE uspRandomizePatient @intVisitID OUTPUT, 13, @dtmVisit OUTPUT, 2
--PRINT 'VisitID = ' + CONVERT(VARCHAR, @intVisitID)



--SELECT * FROM TPatients
--SELECT * FROM TVisits

--SELECT * FROM TRandomCodes

--SELECT * FROM TDrugKits



