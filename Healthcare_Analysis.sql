/* ============================================================================
   HEALTHCARE OPERATIONS & REVENUE ANALYSIS SCRIPT (T-SQL / SQL Server)
   Author: Akason (GitHub: akasonthedata-analyst)
   Tables: [dbo].[Patients], [dbo].[Appointments], [dbo].[Doctors]
   Purpose: Analyze appointment outcomes, department revenue, no-show rates, 
            and insurance coverage, then create a Tableau-ready view.
   ============================================================================ */

-- 1. EXECUTIVE KPI SUMMARY: Appointment Status & Revenue Breakdown
SELECT 
    Status,
    COUNT(*) AS TotalAppointments,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS DECIMAL(5,2)) AS PercentageShare,
    SUM(Cost) AS TotalRevenue,
    CAST(AVG(Cost) AS DECIMAL(10,2)) AS AvgVisitCost
FROM [dbo].[Appointments]
GROUP BY Status
ORDER BY TotalAppointments DESC;


-- 2. DEPARTMENT & SPECIALTY PERFORMANCE (Revenue + No-Show Rates)
SELECT 
    d.Department,
    d.Specialty,
    COUNT(a.AppointmentID) AS TotalBookings,
    SUM(CASE WHEN a.Status = 'Completed' THEN 1 ELSE 0 END) AS CompletedVisits,
    SUM(CASE WHEN a.Status = 'No Show' THEN 1 ELSE 0 END) AS NoShows,
    SUM(CASE WHEN a.Status = 'Canceled' THEN 1 ELSE 0 END) AS Cancellations,
    CAST(SUM(CASE WHEN a.Status = 'No Show' THEN 1 ELSE 0 END) * 100.0 / COUNT(a.AppointmentID) AS DECIMAL(5,2)) AS NoShowRatePct,
    SUM(a.Cost) AS TotalRevenue
FROM [dbo].[Appointments] a
JOIN [dbo].[Doctors] d
    ON a.DoctorID = d.DoctorID
GROUP BY d.Department, d.Specialty
ORDER BY TotalRevenue DESC;


-- 3. INSURANCE PROVIDER & PATIENT DEMOGRAPHIC ANALYSIS
SELECT 
    p.InsuranceProvider,
    COUNT(DISTINCT p.PatientID) AS UniquePatients,
    COUNT(a.AppointmentID) AS TotalVisits,
    SUM(a.Cost) AS TotalBilledRevenue,
    CAST(AVG(a.Cost) AS DECIMAL(10,2)) AS AvgSpendPerVisit,
    SUM(CASE WHEN a.Status = 'No Show' THEN 1 ELSE 0 END) AS NoShowCount
FROM [dbo].[Appointments] a
JOIN [dbo].[Patients] p
    ON a.PatientID = p.PatientID
GROUP BY p.InsuranceProvider
ORDER BY TotalBilledRevenue DESC;


-- 4. TOP REVENUE-GENERATING DOCTORS (Using Window Function RANK)
SELECT 
    d.DoctorID,
    d.DoctorName,
    d.Specialty,
    d.Department,
    COUNT(a.AppointmentID) AS TotalAppointments,
    SUM(a.Cost) AS TotalRevenue,
    RANK() OVER (ORDER BY SUM(a.Cost) DESC) AS RevenueRank
FROM [dbo].[Appointments] a
JOIN [dbo].[Doctors] d
    ON a.DoctorID = d.DoctorID
WHERE a.Status = 'Completed'
GROUP BY d.DoctorID, d.DoctorName, d.Specialty, d.Department;


-- 5. CREATE CLEAN TABLEAU-READY MASTER VIEW
GO
CREATE OR ALTER VIEW vw_Healthcare_Analysis AS
SELECT 
    a.AppointmentID,
    CAST(a.AppointmentDate AS DATE) AS AppointmentDate,
    DATENAME(MONTH, a.AppointmentDate) AS AppointmentMonth,
    MONTH(a.AppointmentDate) AS MonthNumber,
    a.Status,
    -- Flag lost/at-risk appointments for quick KPI filtering in Tableau
    CASE 
        WHEN a.Status = 'Completed' THEN 'Realized Revenue'
        WHEN a.Status = 'No Show'   THEN 'No-Show Penalty'
        ELSE 'Lost / Canceled'
    END AS RevenueCategory,
    a.Cost,
    -- Patient Details & Age Group Segmentation
    p.PatientID,
    p.PatientName,
    p.Age,
    CASE 
        WHEN p.Age < 30 THEN 'Young Adult (18-29)'
        WHEN p.Age BETWEEN 30 AND 49 THEN 'Adult (30-49)'
        WHEN p.Age BETWEEN 50 AND 64 THEN 'Middle-Aged (50-64)'
        ELSE 'Senior (65+)'
    END AS AgeGroup,
    p.City AS PatientCity,
    p.InsuranceProvider,
    -- Doctor & Department Details
    d.DoctorID,
    d.DoctorName,
    d.Specialty,
    d.Department
FROM [dbo].[Appointments] a
INNER JOIN [dbo].[Patients] p
    ON a.PatientID = p.PatientID
INNER JOIN [dbo].[Doctors] d
    ON a.DoctorID = d.DoctorID;
GO

-- Verify final view output
SELECT TOP 50 * 
FROM vw_Healthcare_Analysis;
