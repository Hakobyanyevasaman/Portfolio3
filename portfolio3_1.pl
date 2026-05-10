:- use_module(library(clpfd)).

solve_problem(Professor) :-
    % 1. variables
    % Every variable represents an office number (1-5)
    Departments = [CompSci, Philosophy, History, Mathematics, SomeOtherDep],
    Cars = [Volvo, BMW, Mercedes, Tesla, Audi],
    OfficeColors = [Red, Yellow, Blue, Green, White],
    ResearchTopics = [QuantumPhysics, AI, MedievalLiterature, Neuroscience, ClimateChange],
    Drinks = [Espresso, HerbalTea, BlackCoffee, GreenTea, SomeOtherDrink],
    Universities = [Oxford, Cambridge, Stanford, MIT, Harvard],

    % 2. domain assignment
    %putting everyhting in a list for a convenient domain assignment
    AllVars = [CompSci, Philosophy, History, Mathematics, SomeOtherDep,
               Volvo, BMW, Mercedes, Tesla, Audi,
               Red, Yellow, Blue, Green, White,
               QuantumPhysics, AI, MedievalLiterature, Neuroscience, ClimateChange,
               Espresso, HerbalTea, BlackCoffee, GreenTea, SomeOtherDrink,
               Oxford, Cambridge, Stanford, MIT, Harvard],

    AllVars ins 1..5,

    % 3. global constraints
    all_different(Departments),
    all_different(Cars),
    all_different(OfficeColors),
    all_different(ResearchTopics),
    all_different(Drinks),
    all_different(Universities),


    CompSci #= Blue,
    Oxford #= Tesla,
    AI #= Espresso,
    Cambridge #= 1,
    abs(BMW - Green) #= 1,
    ClimateChange #= HerbalTea,
    Mathematics #= Red,
    Mercedes #= QuantumPhysics,
    GreenTea #= 3,
    abs(Cambridge - Yellow) #= 1,
    Volvo #= Philosophy,
    abs(Neuroscience - Audi) #= 1,
    History #= BlackCoffee,
    White #= MIT,
    Stanford #= Harvard + 1,

    labeling([ff], AllVars),
    %label(AllVars),

    %%AI generated for better readability 
    % 6. Mapping the result back to the specific question
    ( CompSci     =:= MedievalLiterature -> Professor = 'Computer Science'
    ; Mathematics =:= MedievalLiterature -> Professor = 'Mathematics'
    ; History     =:= MedievalLiterature -> Professor = 'History'
    ; Philosophy  =:= MedievalLiterature -> Professor = 'Philosophy'
    ; Professor   = 'Other Department'
    ).