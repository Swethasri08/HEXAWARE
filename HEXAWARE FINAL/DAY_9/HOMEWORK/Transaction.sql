
-- DAY 9 - TRANSACTION PRACTICAL
-- Learner Enrollment Transaction

USE TMS_DB;
GO

-- Step 1: Declare learner and batch details

DECLARE @LearnerID INT = 101;
DECLARE @BatchID INT = 405;
DECLARE @EnrollmentID INT;
DECLARE @AvailableSeats INT;

BEGIN TRY

    -- Step 2: Start transaction

    BEGIN TRANSACTION;

    -- Step 3: Check whether the batch exists
    -- UPDLOCK and HOLDLOCK protect the batch row
    -- while this transaction is running.

    IF NOT EXISTS (
        SELECT 1
        FROM Batch WITH (UPDLOCK, HOLDLOCK)
        WHERE Batch_ID = @BatchID
    )
    BEGIN
        THROW 50001, 'Batch does not exist.', 1;
    END;

    -- Step 4: Check available seats

    SELECT
        @AvailableSeats = Batch_Capacity - Enrolled_Count
    FROM Batch
    WHERE Batch_ID = @BatchID;

    IF @AvailableSeats <= 0
    BEGIN
        THROW 50002, 'No seats available in this batch.', 1;
    END;

    -- Step 5: Decrease available seats
    -- By increasing Enrolled_Count by one.

    UPDATE Batch
    SET Enrolled_Count = Enrolled_Count + 1
    WHERE Batch_ID = @BatchID;

    -- Step 6: Generate the next Enrollment ID

    SELECT
        @EnrollmentID = ISNULL(MAX(Enrollment_ID), 500) + 1
    FROM Enrollment WITH (UPDLOCK, HOLDLOCK);

    -- Step 7: Insert enrollment record

    INSERT INTO Enrollment
    (
        Enrollment_ID,
        Learner_ID,
        Batch_ID,
        Enrollment_Date,
        Enrollment_Status
    )
    VALUES
    (
        @EnrollmentID,
        @LearnerID,
        @BatchID,
        GETDATE(),
        'Active'
    );

    -- Step 8: Commit both operations

    COMMIT TRANSACTION;

    PRINT 'Learner enrolled successfully!';
    PRINT 'Transaction committed.';

END TRY

BEGIN CATCH

    -- Step 9: Roll back if any operation fails

    IF @@TRANCOUNT > 0
    BEGIN
        ROLLBACK TRANSACTION;
    END;

    PRINT 'Enrollment failed!';
    PRINT ERROR_MESSAGE();
    PRINT 'Transaction rolled back.';

END CATCH;
GO
