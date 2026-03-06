select  p.PatientNumber,
        p.FirstName,
        p.LastName,
        p.PatientGender,
        p.PatientAge,
        p.Email,
        p.City,
        p.[State],

        l.LocationName , 
        ds.[Date] as DateService, 
        ds.[Year] as YearService,
        ds.[Month] as MonthService,
        ds.[DayName] as DayService,
        dp.[Date] as DatePosting,

    
        

       from FactTable f join dimPatient p on f.dimPatientPK = p.dimPatientPK 

       join dimLocation l on f.dimLocationPK  =  l.dimLocationPK

       join dimDate ds on f.dimDateServicePK = ds.dimDatePostPK 

       join dimDate dp on f.dimDatePostPK  = dp.dimDatePostPK 

    

       WHERE
    p.PatientNumber = 21384136
