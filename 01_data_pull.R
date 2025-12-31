

###### PULLING ALL THE DATA FROM THE CENSUS FOR ANALYZATION ###### 


# LOADING PACKAGES 
  library(tidycensus)
  library(dplyr)
  library(readr)
  
  
# READING IN CENSUS API KEY 
  #census_api_key("73a5b1f3365b1343ddb99e553693a8cda46ceb8d", install = TRUE)
  readRenviron("~/.Renviron")
  Sys.getenv("CENSUS_API_KEY") 

  
# SETTING FOLDER PATHS 
    top_folder <- "projects/Economic & Social project/"
  
    
    
##### BEGIN PULLING DATA AND OUTPUTTING DATASETS TO CSV'S #####  
  
    year_to_pull <- 2022
  
  # HEALTH INSURANCE COVERAGE    
    insurance_state <- get_acs(
      geography = "state",
      variables = "B27010_017",
      year = year_to_pull,
      survey = "acs5",
      output = "wide"
    )
    
  

  write.csv(insurance_state, 
            file = paste0(top_folder, "Data/raw/uninsured_by_state_2022.csv"), row.names = F)  
  
  
  # MEDIAN HOUSEHOLD INCOME  
  
  
  # -------------------------------
  # 2. Median Household Income
  # -------------------------------
  income_state <- get_acs(
    geography = "state",
    variables = "B19013_001",
    year = year_to_pull,
    survey = "acs5",
    output = "wide"
  )
  

  
  write.csv(income_state, 
            file = paste0(top_folder, "Data/raw/median_income_by_state_2022.csv"), row.names = F)  
  
  # -------------------------------
  # 3. Poverty Rate
  # -------------------------------
  poverty_state <- get_acs(
    geography = "state",
    variables = "B17001_002",
    year = year_to_pull,
    survey = "acs5",
    output = "wide"
  )
  
  write.csv(poverty_state, 
            file = paste0(top_folder, "Data/raw/poverty_by_state_2022.csv"), row.names = F)  
  
  
  
  # -------------------------------
  # 4. Educational Attainment (Bachelor’s or higher)
  # -------------------------------
  edu_vars_full <- c(
    "B15003_001",  # Total population (age 25+)
    "B15003_002",  # No schooling
    "B15003_010",  # 9th to 12th grade, no diploma
    "B15003_017",  # High school graduate
    "B15003_021",  # Some college, no degree
    "B15003_022", "B15003_023", "B15003_024", "B15003_025"  # Bachelor’s and above
  )
  
  edu_raw <- get_acs(
    geography = "state",
    variables = edu_vars_full,
    year = year_to_pull,
    survey = "acs5"
  )
  
  # GROUPING EDU CATEGORIES & MAKING TABLE WIDE 
    edu_summary <- edu_raw %>%
      mutate(group = case_when(
        variable == "B15003_001" ~ "Total_25plus",
        variable %in% c("B15003_002", "B15003_010") ~ "No_Diploma",
        variable %in% c("B15003_017", "B15003_021") ~ "HS_or_SomeCollege",
        variable %in% c("B15003_022", "B15003_023", "B15003_024", "B15003_025") ~ "Bachelors_or_Higher"
      )) %>%
      group_by(NAME, group) %>%
      summarize(total = sum(estimate), .groups = "drop") %>%
      tidyr::pivot_wider(names_from = group, values_from = total)
  
  # Save the grouped education file
  write.csv(edu_summary,
            file = paste0(top_folder, "Data/raw/education_grouped_by_state_2022.csv"),
            row.names = FALSE)
  
  
  # -------------------------------
  # 5. Race – Black or African American Population
  # -------------------------------
  # Define race variables
    race_vars <- c(
      White = "B02001_002",
      Black = "B02001_003",
      Native = "B02001_004",
      Asian = "B02001_005",
      Hawaiian = "B02001_006",
      Other = "B02001_007",
      Multiracial = "B02001_008"
    )
  
  # Pull race data by state
    race_data <- get_acs(
      geography = "state",
      variables = race_vars,
      year = year_to_pull,
      survey = "acs5"
    )
  
  # Reshape to wide format
    race_wide <- race_data %>%
      select(NAME, variable, estimate) %>%
      tidyr::pivot_wider(
        names_from = variable,
        values_from = estimate
      )
  
  # Export to CSV
    write.csv(race_wide,
            file = paste0(top_folder, "Data/raw/race_population_by_state_2022.csv"),
            row.names = FALSE)
  
  
  # -------------------------------
  # 6. Total Population (for rate calculations)
  # -------------------------------
  total_pop_state <- get_acs(
    geography = "state",
    variables = "B01003_001",
    year = year_to_pull,
    survey = "acs5",
    output = "wide"
  )
  

  write.csv(total_pop_state, 
            file = paste0(top_folder, "Data/raw/total_population_by_state_2022.csv"), row.names = F)  
  
  
  
  
  