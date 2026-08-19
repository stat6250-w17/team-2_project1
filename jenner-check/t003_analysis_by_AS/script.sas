/* Adapted from STAT6250-01_w17-team-2_project1_data_analysis_by_AS.sas
   (stat6250-w17/team-2_project1). */

/* This bundle replaces the original %include-based setup macro (which loads
   STAT6250-01_w17-team-2_project1_data_preparation.sas from a path relative
   to the SAS Enterprise Guide project folder) with a direct load of
   CAASP1516_analytic_file -- the same real excerpt of the public CAASPP
   2015/2016 research file used in this bundle set's t001_data_preparation,
   which is itself built by this project's own PROC SQL UNION. Column layout
   matches the SELECT list in
   STAT6250-01_w17-team-2_project1_data_preparation.sas. SubgroupDescription
   and SubgroupCategory are filled in from a Subgroup_ID lookup after the
   DATALINES read (rather than parsed inline) so their literal leading-space,
   quoted text survives byte-for-byte, matching the real CAASPP Subgroup
   lookup worksheet's cell values -- the same values this project's own
   analysis code matches against (e.g. WHERE subgroupCategory = ' "Parent
   Education"'). From "proc contents" onward, the code is unmodified from the
   original file. */

data CAASP1516_analytic_file;
  length County $20 District_Name $40 School_Code 8 School_name $40 Test_Year 8
         Subgroup_ID 8 SubgroupDescription $80 SubgroupCategory $40 Test_Type $1
         Total_CAASPP_Enrollment 8 Total_Tested_At_Entity_Level 8
         Total_Tested_with_Scores 8 Grade 8 Test_Id 8 Test_Name $30
         CAASPP_Reported_Enrollment 8 Students_Tested 8 Mean_Scale_Score 8
         Percentage_Standard_Exceeded 8 Percentage_Standard_Met 8
         pcnt_met_and_above 8 Percentage_Standard_Nearly_Met 8
         Percentage_Standard_Not_Met 8 Students_with_Scores 8
         Area_1_Percentage_Above_Standard 8 Area_1_Percentage_Near_Standard 8
         Area_1_Percentage_Below_Standard 8 Area_2_Percentage_Above_Standard 8
         Area_2_Percentage_Near_Standard 8 Area_2_Percentage_Below_Standard 8
         Area_3_Percentage_Above_Standard 8 Area_3_Percentage_Near_Standard 8
         Area_3_Percentage_Below_Standard 8 Area_4_Percentage_Above_Standard 8
         Area_4_Percentage_Near_Standard 8 Area_4_Percentage_Below_Standard 8;
  infile datalines dlm='~';
  input County $ District_Name $ School_Code School_name $ Test_Year
        Subgroup_ID Test_Type $
        Total_CAASPP_Enrollment Total_Tested_At_Entity_Level
        Total_Tested_with_Scores Grade Test_Id Test_Name $
        CAASPP_Reported_Enrollment Students_Tested Mean_Scale_Score
        Percentage_Standard_Exceeded Percentage_Standard_Met
        pcnt_met_and_above Percentage_Standard_Nearly_Met
        Percentage_Standard_Not_Met Students_with_Scores
        Area_1_Percentage_Above_Standard Area_1_Percentage_Near_Standard
        Area_1_Percentage_Below_Standard Area_2_Percentage_Above_Standard
        Area_2_Percentage_Near_Standard Area_2_Percentage_Below_Standard
        Area_3_Percentage_Above_Standard Area_3_Percentage_Near_Standard
        Area_3_Percentage_Below_Standard Area_4_Percentage_Above_Standard
        Area_4_Percentage_Near_Standard Area_4_Percentage_Below_Standard;

  /* Subgroup lookup, matching the real CAASPP Subgroup worksheet's cell text
     (leading space + embedded quotes preserved) for the subgroups this
     project's analysis scripts query. */
  if Subgroup_ID = 3 then do; SubgroupDescription = ' "Males"'; SubgroupCategory = ' "Gender"'; end;
  if Subgroup_ID = 4 then do; SubgroupDescription = ' "Females"'; SubgroupCategory = ' "Gender"'; end;
  if Subgroup_ID = 6 then do; SubgroupDescription = ' "Fluent-English Proficient and English Only"'; SubgroupCategory = ' "English-Language Fluency"'; end;
  if Subgroup_ID = 7 then do; SubgroupDescription = ' "Initially-Fluent English Proficient (I-FEP)"'; SubgroupCategory = ' "English-Language Fluency"'; end;
  if Subgroup_ID = 8 then do; SubgroupDescription = ' "Reclassified-Fluent English Proficient (R-FEP)"'; SubgroupCategory = ' "English-Language Fluency"'; end;
  if Subgroup_ID = 31 then do; SubgroupDescription = ' "Economically Disadvantaged"'; SubgroupCategory = ' "Economic Status"'; end;
  if Subgroup_ID = 90 then do; SubgroupDescription = ' "Not a High School Graduate"'; SubgroupCategory = ' "Parent Education"'; end;
  if Subgroup_ID = 91 then do; SubgroupDescription = ' "High School Graduate"'; SubgroupCategory = ' "Parent Education"'; end;
  if Subgroup_ID = 92 then do; SubgroupDescription = ' "Some College (Includes AA Degree)"'; SubgroupCategory = ' "Parent Education"'; end;
  if Subgroup_ID = 93 then do; SubgroupDescription = ' "College Graduate"'; SubgroupCategory = ' "Parent Education"'; end;
  if Subgroup_ID = 94 then do; SubgroupDescription = ' "Graduate School/Post Graduate"'; SubgroupCategory = ' "Parent Education"'; end;
  if Subgroup_ID = 111 then do; SubgroupDescription = ' "Not Economically Disadvantaged"'; SubgroupCategory = ' "Economic Status"'; end;
  if Subgroup_ID = 120 then do; SubgroupDescription = ' "English Learners Enrolled in School in the U.S. Less Than 12 Months"'; SubgroupCategory = ' "English-Language Fluency"'; end;
  if Subgroup_ID = 142 then do; SubgroupDescription = ' "English Learners Enrolled in School in the U.S. 12 Months or More"'; SubgroupCategory = ' "English-Language Fluency"'; end;
  if Subgroup_ID = 160 then do; SubgroupDescription = ' "English Learner"'; SubgroupCategory = ' "English-Language Fluency"'; end;
  if Subgroup_ID = 180 then do; SubgroupDescription = ' "English Only"'; SubgroupCategory = ' "English-Language Fluency"'; end;
  datalines;
Alameda County~Fremont Unified School District~130062~American High~2015~3~B~958~936~495~11~2~Mathematics~432~231~2637.1~36~20~56~18~27~228~46~23~31~36~47~17~38~46~16~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~3~B~958~936~495~11~1~English Language Arts~432~231~2637.2~43~28~71~17~13~230~50~34~15~48~37~15~28~56~17~47~42~11
Alameda County~Fremont Unified School District~130062~American High~2015~4~B~958~936~441~11~2~Mathematics~432~193~2658.9~35~25~60~21~19~192~46~34~20~36~44~20~40~50~10~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~4~B~958~936~441~11~1~English Language Arts~432~194~2669.2~47~39~86~9~5~193~56~36~8~60~34~6~36~59~5~59~33~8
Alameda County~Fremont Unified School District~130534~Irvington High~2015~3~B~171~156~91~7~2~Mathematics~25~14~2585.4~29~29~57~36~7~14~36~43~21~36~50~14~21~79~0~0~0~0
Alameda County~Fremont Unified School District~130534~Irvington High~2015~3~B~171~156~91~7~1~English Language Arts~25~14~2569.9~21~36~57~29~14~14~29~57~14~21~64~14~0~86~14~43~43~14
Alameda County~Fremont Unified School District~130534~Irvington High~2015~4~B~171~156~65~7~2~Mathematics~25~11~2482.5~0~9~9~55~36~11~0~36~64~0~55~45~0~64~36~0~0~0
Alameda County~Fremont Unified School District~130534~Irvington High~2015~4~B~171~156~65~7~1~English Language Arts~25~11~2514.2~0~45~45~18~36~11~0~55~45~9~64~27~9~55~36~18~64~18
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~3~B~247~244~134~3~2~Mathematics~62~26~2430.6~12~23~35~50~15~26~27~50~23~15~62~23~12~77~12~0~0~0
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~3~B~247~244~134~3~1~English Language Arts~62~26~2402.2~8~31~38~31~31~26~8~62~31~12~54~35~23~58~19~12~69~19
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~3~B~247~244~134~4~1~English Language Arts~74~40~2432.6~10~13~23~25~53~40~10~43~48~10~55~35~10~68~23~10~48~43
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~3~B~247~244~134~4~2~Mathematics~74~41~2453.2~7~29~37~27~37~41~24~27~49~17~51~32~12~51~37~0~0~0
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~4~B~247~244~110~3~2~Mathematics~62~34~2421.5~12~29~41~32~26~34~26~41~32~26~35~38~18~56~26~0~0~0
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~4~B~247~244~110~3~1~English Language Arts~62~34~2403.8~15~15~29~44~26~34~12~47~41~21~47~32~6~79~15~9~65~26
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~4~B~247~244~110~4~1~English Language Arts~74~32~2461.8~13~34~47~25~28~32~13~66~22~19~59~22~19~56~25~13~66~22
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2015~4~B~247~244~110~4~2~Mathematics~74~32~2439.6~6~19~25~44~31~32~9~47~44~3~66~31~6~47~47~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~6~B~958~936~864~11~1~English Language Arts~432~401~2658.8~47~34~81~12~7~400~56~35~10~56~34~10~34~56~10~55~37~9
Alameda County~Fremont Unified School District~130062~American High~2015~6~B~958~936~864~11~2~Mathematics~432~401~2652.7~36~23~59~19~21~398~48~28~24~37~45~18~40~47~13~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~7~B~958~936~123~11~1~English Language Arts~432~63~2708.6~68~29~97~3~0~63~76~21~3~71~29~0~44~54~2~75~22~3
Alameda County~Fremont Unified School District~130062~American High~2015~7~B~958~936~123~11~2~Mathematics~432~63~2737.2~65~17~83~13~5~63~75~19~6~62~37~2~68~32~0~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~8~B~958~936~271~11~1~English Language Arts~432~112~2653.3~42~36~78~16~6~112~53~39~8~55~37~8~33~56~11~53~38~9
Alameda County~Fremont Unified School District~130062~American High~2015~8~B~958~936~271~11~2~Mathematics~432~112~2653.5~36~25~61~21~18~111~46~32~22~35~49~16~38~49~14~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~180~B~958~936~470~11~1~English Language Arts~432~226~2647.7~44~34~78~12~10~225~51~37~12~52~35~13~31~57~12~50~40~11
Alameda County~Fremont Unified School District~130062~American High~2015~180~B~958~936~470~11~2~Mathematics~432~226~2628.6~29~23~52~21~28~224~41~28~31~31~46~23~33~51~16~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~142~B~958~936~61~11~1~English Language Arts~432~22~2524~9~14~23~36~41~22~9~36~55~5~59~36~0~68~32~14~64~23
Alameda County~Fremont Unified School District~130062~American High~2015~142~B~958~936~61~11~2~Mathematics~432~22~2538~19~10~29~14~57~21~19~29~52~19~52~29~14~57~29~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~160~B~958~936~69~11~1~English Language Arts~432~23~2524~9~14~23~36~41~22~9~36~55~5~59~36~0~68~32~14~64~23
Alameda County~Fremont Unified School District~130062~American High~2015~160~B~958~936~69~11~2~Mathematics~432~22~2538~19~10~29~14~57~21~19~29~52~19~52~29~14~57~29~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~92~B~958~936~159~11~1~English Language Arts~432~70~2605~25~40~65~18~18~68~43~38~19~35~41~24~26~53~21~34~51~15
Alameda County~Fremont Unified School District~130062~American High~2015~92~B~958~936~159~11~2~Mathematics~432~69~2576.5~13~24~37~25~37~67~22~33~45~15~55~30~16~61~22~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~93~B~958~936~355~11~1~English Language Arts~432~168~2660.5~50~32~82~12~7~168~55~36~10~58~34~8~33~55~11~55~37~8
Alameda County~Fremont Unified School District~130062~American High~2015~93~B~958~936~355~11~2~Mathematics~432~168~2654.2~36~24~60~20~20~168~45~31~24~37~46~17~43~46~11~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~94~B~958~936~268~11~1~English Language Arts~432~121~2690.4~61~28~89~8~2~121~67~26~7~71~26~3~38~58~4~68~27~5
Alameda County~Fremont Unified School District~130062~American High~2015~94~B~958~936~268~11~2~Mathematics~432~121~2707.8~54~23~78~13~10~120~68~21~11~53~38~9~53~40~7~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~90~B~958~936~35~11~1~English Language Arts~432~16~2611.4~19~44~63~19~19~16~38~50~13~25~56~19~19~63~19~50~31~19
Alameda County~Fremont Unified School District~130062~American High~2015~90~B~958~936~35~11~2~Mathematics~432~16~2603.6~19~31~50~6~44~16~38~25~38~31~38~31~19~69~13~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~91~B~958~936~104~11~1~English Language Arts~432~43~2611.1~26~35~60~23~16~43~40~42~19~35~47~19~23~60~16~30~53~16
Alameda County~Fremont Unified School District~130062~American High~2015~91~B~958~936~104~11~2~Mathematics~432~43~2596.4~29~10~38~26~36~42~36~29~36~26~48~26~33~43~24~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~31~B~958~936~205~11~1~English Language Arts~432~93~2601.9~24~38~61~22~17~93~32~46~22~29~49~22~23~58~19~35~52~13
Alameda County~Fremont Unified School District~130062~American High~2015~31~B~958~936~205~11~2~Mathematics~432~93~2585.8~22~17~39~20~41~92~33~27~40~21~50~29~23~59~18~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2015~111~B~958~936~731~11~1~English Language Arts~432~332~2665.9~51~32~82~11~7~330~59~32~9~61~32~8~34~57~9~57~34~9
Alameda County~Fremont Unified School District~130062~American High~2015~111~B~958~936~731~11~2~Mathematics~432~331~2664.3~39~24~63~19~18~328~50~28~22~41~44~15~44~45~12~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~3~B~268~265~261~11~2~Mathematics~268~265~2655.9~37~21~58~21~21~261~49~26~25~41~40~19~43~41~16~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~3~B~268~261~258~11~1~English Language Arts~268~261~2648.8~43~34~76~14~10~258~45~44~11~55~33~13~33~57~10~52~41~6
Alameda County~Fremont Unified School District~130062~American High~2016~4~B~247~237~234~11~1~English Language Arts~247~237~2654.6~42~36~78~15~7~234~39~50~11~57~35~7~30~63~7~57~36~7
Alameda County~Fremont Unified School District~130062~American High~2016~4~B~247~236~235~11~2~Mathematics~247~236~2641.2~27~29~56~23~21~235~42~31~27~31~51~18~33~52~14~0~0~0
Alameda County~Fremont Unified School District~130534~Irvington High~2016~3~B~97~92~91~4~1~English Language Arts~14~13~2505.4~38~23~62~38~0~13~38~54~8~23~62~15~46~54~0~23~77~0
Alameda County~Fremont Unified School District~130534~Irvington High~2016~3~B~97~92~91~4~2~Mathematics~14~13~2500.5~38~15~54~31~15~13~46~31~23~54~23~23~38~38~23~0~0~0
Alameda County~Fremont Unified School District~130534~Irvington High~2016~3~B~97~92~91~7~2~Mathematics~19~19~2585.8~21~47~68~16~16~19~37~47~16~32~58~11~42~37~21~0~0~0
Alameda County~Fremont Unified School District~130534~Irvington High~2016~3~B~97~92~91~7~1~English Language Arts~19~19~2585.5~26~37~63~32~5~19~37~47~16~47~42~11~37~53~11~26~47~26
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2016~3~B~109~109~109~3~1~English Language Arts~24~24~2399.2~13~17~29~33~38~24~13~54~33~13~46~42~25~50~25~13~50~38
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2016~3~B~110~110~110~3~2~Mathematics~24~24~2424.5~8~38~46~38~17~24~25~42~33~17~50~33~29~54~17~0~0~0
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2016~4~B~109~106~106~3~2~Mathematics~18~18~2452.3~17~50~67~22~11~18~39~56~6~33~50~17~39~44~17~0~0~0
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2016~4~B~109~105~105~3~1~English Language Arts~18~17~2413.1~18~24~41~29~29~17~0~65~35~24~47~29~0~76~24~24~47~29
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2016~4~B~109~105~105~4~1~English Language Arts~36~34~2474~24~29~53~26~21~34~18~53~29~29~59~12~12~71~18~18~68~15
Alameda County~Fremont Unified School District~6000541~John F. Kennedy High~2016~4~B~109~106~106~4~2~Mathematics~36~34~2461~12~24~35~47~18~34~21~32~47~15~56~29~15~59~26~0~0~0
Alameda County~Fremont Unified School District~6056873~American High Continuation~2016~4~B~517~504~504~7~2~Mathematics~254~245~2582.7~35~24~58~22~20~245~40~34~26~41~42~17~38~44~18~0~0~0
Alameda County~Fremont Unified School District~6056873~American High Continuation~2016~4~B~517~497~496~7~1~English Language Arts~254~240~2597.3~37~33~69~16~15~239~41~41~18~51~36~13~26~66~9~46~40~13
Alameda County~Fremont Unified School District~130062~American High~2016~6~B~488~474~469~11~1~English Language Arts~488~474~2660.7~44~36~80~15~5~469~43~48~9~57~35~8~33~61~6~56~38~6
Alameda County~Fremont Unified School District~130062~American High~2016~6~B~488~474~469~11~2~Mathematics~488~474~2657~34~25~59~22~19~469~47~29~24~38~45~17~40~46~13~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~7~B~63~60~60~11~1~English Language Arts~63~60~2705.5~62~32~93~5~2~60~60~38~2~72~25~3~48~48~3~70~25~5
Alameda County~Fremont Unified School District~130062~American High~2016~7~B~63~60~60~11~2~Mathematics~63~60~2711.7~48~33~82~12~7~60~70~20~10~50~42~8~57~35~8~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~8~B~187~183~181~11~1~English Language Arts~187~183~2659.7~41~39~80~17~3~181~42~51~7~56~39~6~27~68~4~59~38~3
Alameda County~Fremont Unified School District~130062~American High~2016~8~B~187~183~181~11~2~Mathematics~187~183~2667.1~35~24~60~27~14~181~48~31~21~40~47~13~42~48~10~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~180~B~238~231~228~11~1~English Language Arts~238~231~2649.6~42~35~76~16~8~228~40~47~13~55~34~11~33~58~8~51~42~7
Alameda County~Fremont Unified School District~130062~American High~2016~180~B~238~231~228~11~2~Mathematics~238~231~2634.7~29~24~53~21~26~228~40~30~30~33~45~23~35~48~17~0~0~0
Alameda County~Fremont Unified School District~6111330~Fremont Adult School~2016~120~B~15~15~14~3~2~Mathematics~13~13~2510.7~58~33~92~8~0~12~58~42~0~75~17~8~67~33~0~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~142~B~23~23~22~11~1~English Language Arts~23~23~2460~5~9~14~14~73~22~5~32~63~17~17~67~5~26~68~11~53~37
Alameda County~Fremont Unified School District~130062~American High~2016~142~B~23~23~23~11~2~Mathematics~23~23~2496.1~9~9~17~13~70~23~18~9~73~14~36~50~9~43~48~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~160~B~27~24~23~11~1~English Language Arts~27~24~2465.7~4~13~17~13~70~23~5~35~60~16~21~63~5~30~65~10~55~35
Alameda County~Fremont Unified School District~130062~American High~2016~160~B~27~27~27~11~2~Mathematics~27~27~2508~7~11~19~19~63~27~15~15~69~12~42~46~7~48~44~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~92~B~90~87~86~11~1~English Language Arts~90~87~2613.4~21~49~70~20~10~86~25~61~14~38~47~15~19~71~10~46~45~8
Alameda County~Fremont Unified School District~130062~American High~2016~92~B~90~87~86~11~2~Mathematics~90~87~2594.6~20~22~42~24~34~86~28~31~41~21~52~26~24~52~23~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~93~B~190~182~182~11~1~English Language Arts~190~182~2659.8~44~36~80~12~8~182~44~46~11~58~34~7~31~62~7~57~38~6
Alameda County~Fremont Unified School District~130062~American High~2016~93~B~190~185~184~11~2~Mathematics~190~185~2648.8~28~29~57~24~18~184~44~33~23~33~48~19~34~53~13~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~94~B~152~146~144~11~1~English Language Arts~152~146~2686.5~60~26~87~8~5~144~55~36~9~70~25~4~48~48~5~66~31~3
Alameda County~Fremont Unified School District~130062~American High~2016~94~B~152~146~145~11~2~Mathematics~152~146~2711.6~54~22~77~14~10~145~68~21~11~57~34~10~60~32~8~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~90~B~21~21~21~11~1~English Language Arts~21~21~2624.3~29~38~67~29~5~21~33~52~14~57~24~19~24~62~14~38~52~10
Alameda County~Fremont Unified School District~130062~American High~2016~90~B~21~21~21~11~2~Mathematics~21~21~2591~14~19~33~33~33~21~24~33~43~24~52~24~19~52~29~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~91~B~55~55~52~11~1~English Language Arts~55~55~2590.3~23~29~52~29~19~52~25~62~13~37~38~25~13~67~19~33~48~19
Alameda County~Fremont Unified School District~130062~American High~2016~91~B~55~55~53~11~2~Mathematics~55~55~2573.5~9~23~32~26~42~53~21~30~49~19~53~28~21~55~25~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~31~B~118~113~111~11~1~English Language Arts~118~113~2588.4~19~37~56~25~19~111~26~53~21~38~36~25~19~68~13~36~48~17
Alameda County~Fremont Unified School District~130062~American High~2016~31~B~118~115~115~11~2~Mathematics~118~115~2572.7~15~19~34~27~39~115~26~27~47~21~45~34~17~52~31~0~0~0
Alameda County~Fremont Unified School District~130062~American High~2016~111~B~397~385~381~11~1~English Language Arts~397~385~2669.9~49~34~83~12~5~381~46~45~8~61~33~6~36~57~7~60~36~4
Alameda County~Fremont Unified School District~130062~American High~2016~111~B~397~386~381~11~2~Mathematics~397~386~2671.9~38~26~64~20~16~381~51~29~20~41~45~14~45~45~10~0~0~0
;
run;

proc contents data = CAASP1516_analytic_file; /* Use this data in all your analysis code */
run;


/************************ COMMON CODE IN ALL ANALYSIS FILES TILL HERE*********/

*---------------------------------REPORT 1------------------------------------;
title1
"Research Question: Find the mean scores of various subgroups based on 
 parent education level ";

title2
"Rationale: Does the parent education have an impact on student performance? 
             Are students with support at home able to perform better on SBAC 
             testing?";

title3 
"Subject : English/Language Arts";

*Methodology: Use PROC MEANS to compute the mean of scores for each subgroup of
              students across entire district for each test based on parent 
              education level(English and Mathematics).
;


/*For Test ID 1 - English/Language Arts*/
proc means data=CAASP1516_analytic_file maxdec=2;
     where subgroupCategory =' "Parent Education"'/*only stats for parent ed */ 
       and test_ID = 1                            /*Only english test results*/
       and school_code > 0;
    class subgroupCategory SubgroupDescription;
    var 
	Area_1_Percentage_Above_Standard
	Area_1_Percentage_Near_Standard
	Area_1_Percentage_Below_Standard
	Area_2_Percentage_Above_Standard
	Area_2_Percentage_Near_Standard
	Area_2_Percentage_Below_Standard
	Area_3_Percentage_Above_Standard
	Area_3_Percentage_Near_Standard
	Area_3_Percentage_Below_Standard
	Area_4_Percentage_Above_Standard
	Area_4_Percentage_Near_Standard
	Area_4_Percentage_Below_Standard
	;
/*	label Area_1_Percentage_Above_Standard="Reading % Above Standard";
	label Area_1_Percentage_Near_Standard ="Reading % Near Standard";
	label Area_1_Percentage_Below_Standard="Reading % Below Standard";
	label Area_2_Percentage_Above_Standard="Writing % Above Standard";
	label Area_2_Percentage_Near_Standard ="Writing % Near Standard";
	label Area_2_Percentage_Below_Standard="Writing % Below Standard";
	label Area_3_Percentage_Above_Standard="Listening % Above Standard";
	label Area_3_Percentage_Near_Standard ="Listening % Near Standard";
	label Area_3_Percentage_Below_Standard="Listening % Below Standard";
	label Area_4_Percentage_Above_Standard="Research/Inquiry % Above Standard";
	label Area_4_Percentage_Near_Standard ="Research/Inquiry % Near Standard";
	label Area_4_Percentage_Below_Standard="Research/Inquiry % Below Standard";
	
*/
run;


title3 
"Subject : Mathematics";

/*For Test ID 2 - Mathematics*/
proc means data=CAASP1516_analytic_file maxdec=2;
     where subgroupCategory =' "Parent Education"' /*only stats for parent ed */
       and test_ID = 2                         /*Only mathematics test results*/
       and school_code > 0;
    class subgroupcategory SubgroupDescription;
    var 
	Area_1_Percentage_Above_Standard
	Area_1_Percentage_Near_Standard
	Area_1_Percentage_Below_Standard
	Area_2_Percentage_Above_Standard
	Area_2_Percentage_Near_Standard
	Area_2_Percentage_Below_Standard
	Area_3_Percentage_Above_Standard
	Area_3_Percentage_Near_Standard
	Area_3_Percentage_Below_Standard
	;
/*	label Area_1_Percentage_Above_Standard="Concepts/Procedures % Above Standard";
	label Area_1_Percentage_Near_Standard ="Concepts/Procedures % Near Standard";
	label Area_1_Percentage_Below_Standard="Concepts/Procedures % Below Standard";
	label Area_2_Percentage_Above_Standard="Problem Solving/Modeling % Above Standard";
	label Area_2_Percentage_Near_Standard ="Problem Solving/Modeling % Near Standard";
	label Area_2_Percentage_Below_Standard="Problem Solving/Modeling % Below Standard";
	label Area_3_Percentage_Above_Standard="Communicating Reasoning % Above Standard";
	label Area_3_Percentage_Near_Standard ="Communicating Reasoning % Near Standard";
	label Area_3_Percentage_Below_Standard="Communicating Reasoning % Below Standard";
	
*/
run;


*-----------------------------------------------------------------------------;
footnote1
"The results show that there is a definite correlation between the parent education level 
 and the % of students performing above standard in each assessment area."
;



*----------------------------Report 2-----------------------------------------;
title1
"Research Question: Compare performance of boys vs. girls across different 
 grade levels and for each test English and Mathematics";

title2
"Rationale: This would reveal if the SBAC testing methodology is better suited 
            for one gender or if the scores are relatively even.";

title3
"Subject : English/Language Arts";


*
Methodolody: Calculate mean scores for boys and girls for each grade level 
             across the entire county
;

/*Gender results by grade for English*/
proc means data=CAASP1516_analytic_file maxdec=2;
  where subgroupCategory = ' "Gender"' 
    and test_ID = 1                   /*English*/
    and school_code > 0;
    class grade subgroupCategory SubgroupDescription;
    var    Area_1_Percentage_Above_Standard
	   Area_1_Percentage_Near_Standard
	   Area_1_Percentage_Below_Standard
	   Area_2_Percentage_Above_Standard
	   Area_2_Percentage_Near_Standard
	   Area_2_Percentage_Below_Standard
	   Area_3_Percentage_Above_Standard
	   Area_3_Percentage_Near_Standard
	   Area_3_Percentage_Below_Standard
	   Area_4_Percentage_Above_Standard
	   Area_4_Percentage_Near_Standard
	   Area_4_Percentage_Below_Standard
;
run;

title3
"Subject : Mathematics";

/*Gender results by grade for Mathematics*/
proc means data=CAASP1516_analytic_file maxdec=2;
    where subgroupCategory = ' "Gender"' 
    and test_ID = 2                   /*Mathematics*/
    and school_code > 0;
    class grade subgroupCategory SubgroupDescription;
    var    Area_1_Percentage_Above_Standard
	   Area_1_Percentage_Near_Standard
	   Area_1_Percentage_Below_Standard
	   Area_2_Percentage_Above_Standard
	   Area_2_Percentage_Near_Standard
	   Area_2_Percentage_Below_Standard
	   Area_3_Percentage_Above_Standard
	   Area_3_Percentage_Near_Standard
	   Area_3_Percentage_Below_Standard
	   Area_4_Percentage_Above_Standard
	   Area_4_Percentage_Near_Standard
	   Area_4_Percentage_Below_Standard
;
run;

*-----------------------------------------------------------------------------;
footnote1
"The difference between boys and girls for % student performing above/near/below
 standard is wider in English than in Math."
;
*-----------------------------------------------------------------------------;

title1
"Research Question: Find the mean scores for 2015, 2016 by grade level for 
                    each of the Areas of measurement for each test area 
                    (four areas for Language Arts and three for Mathematics)";

title2
"Rationale: Although two years data is not enought o show a trend, it would 
            be interesting to see which areas are consistently most 
            challenging to students.";



*
Methodology: Calculate grade-wise mean scores for each area of assessment 
              and compare how results for 2015 compare with that of 2016. 
;

title3 "Subject : English/Language Arts";

/*Grade wise means for English*/
proc means data=CAASP1516_analytic_file maxdec=2;
     where test_ID = 1 
       and school_code > 0
 	;
    class Test_year grade;
    var
	Area_1_Percentage_Above_Standard
	Area_1_Percentage_Near_Standard
	Area_1_Percentage_Below_Standard
	Area_2_Percentage_Above_Standard
	Area_2_Percentage_Near_Standard
	Area_2_Percentage_Below_Standard
	Area_3_Percentage_Above_Standard
	Area_3_Percentage_Near_Standard
	Area_3_Percentage_Below_Standard
	Area_4_Percentage_Above_Standard
	Area_4_Percentage_Near_Standard
	Area_4_Percentage_Below_Standard    
	;
run;


title3
"Subject : Mathematics";

/*Grade wise means for Mathematics*/
proc means data=CAASP1516_analytic_file maxdec=2;
    where test_ID = 2 
      and school_code > 0;
    class Test_year grade;
    var
	Area_1_Percentage_Above_Standard
	Area_1_Percentage_Near_Standard
	Area_1_Percentage_Below_Standard
	Area_2_Percentage_Above_Standard
	Area_2_Percentage_Near_Standard
	Area_2_Percentage_Below_Standard
	Area_3_Percentage_Above_Standard
	Area_3_Percentage_Near_Standard
	Area_3_Percentage_Below_Standard
	Area_4_Percentage_Above_Standard
	Area_4_Percentage_Near_Standard
	Area_4_Percentage_Below_Standard    
	;
run;


footnote1
"Needs further detailed comparison. But on the outset the results look fairly similar 
.e.g Grade 3 for English and Mathematics show a similar pattern of % above/near/below
standards."
;

title1"";
title2"";
title3"";
footnote1"";
footnote2"";
footnote3"";

*-----------------------------------------------------------------------------;
