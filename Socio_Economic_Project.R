## Socio_Economic_Project



library(dplyr)
library(readr)
library(ggplot2)
library(tidyr)
library(corrr)


# File Path
top_folder <- "projects/Economic & Social project/"

# Load Cleaned Data
data_clean <- read_csv(paste0(top_folder, "Data/clean/state_level_data_2022.csv"), show_col_types = FALSE)

# ====== PLOTS ======

  # Plot 1: Median Income vs. Percent Uninsured
  library(plotly)
    medInc_PercUnins <- ggplot(data_clean, aes(x = Median_Income, y = Percent_Uninsured, text = State)) +
      geom_point(color = "#2b7bb9", size = 4, alpha = 0.8) +
      geom_smooth(method = "lm", se = FALSE, color = "#ff7f0e", linetype = "solid", linewidth = 1.5, alpha = 0.5) +
      scale_x_continuous(
        labels = scales::label_number(scale_cut = scales::cut_short_scale()),
        expand = c(0.01, 0)
      ) +
      labs(
        title = "Median Income vs. Percent Uninsured (2022)",
        subtitle = "Higher median incomes linked to lower uninsured rates by state.",
        x = "Median Household Income (USD)",
        y = "Percent Uninsured"
      ) +
      theme_minimal(base_size = 16) +
      theme(
        plot.title = element_text(face = "bold", size = 20),
        plot.subtitle = element_text(size = 15, color = "#444"),
        axis.title = element_text(face = "bold", size = 14),
        axis.text = element_text(size = 13),
        plot.margin = margin(10, 20, 10, 10)
      )
    medInc_PercUnins <- ggplotly(medInc_PercUnins, tooltip = c("x", "y", "text"))
    


  # Plot 2: Percent Bachelor's vs. Poverty
    PercBach_PercPov <- ggplot(data_clean, aes(x = Percent_Bachelors, y = Percent_Poverty, text = State)) +
      geom_point(color = "#219150", size = 4, alpha = 0.8) +
      geom_smooth(method = "lm", se = FALSE, color = "#703499", linetype = "solid", linewidth = 1.5, alpha = 0.5) +
      labs(
        title = "Bachelor’s Degree % vs. Poverty Rate (2022)",
        subtitle = "Higher education strongly associated with lower poverty.",
        x = "% with Bachelor's Degree or Higher",
        y = "% Below Poverty Line"
      ) +
      theme_minimal(base_size = 16) +
      theme(
        plot.title = element_text(face = "bold", size = 20),
        plot.subtitle = element_text(size = 15, color = "#444"),
        axis.title = element_text(face = "bold", size = 14),
        axis.text = element_text(size = 13),
        plot.margin = margin(10, 20, 10, 10)
      )
    PercBach_PercPov <- ggplotly(PercBach_PercPov, tooltip = c("x", "y", "text"))
    



  # Plot 3: Correlation Matrix
    library(corrr)
    
    summary_vars <- data_clean %>% select(Median_Income, Percent_Uninsured, Percent_Poverty, Percent_Bachelors, 
                                          Percent_White, Percent_Black, Percent_Asian)
    
      cor_matrix <- correlate(summary_vars)
    
    library(tidyr)
      sumVars_clean <- cor_matrix %>%
        stretch() %>%
        mutate(x = factor(x, levels = colnames(summary_vars)),
               y = factor(y, levels = colnames(summary_vars))) %>%
        ggplot(aes(x = x, y = y, fill = r, text = paste0("Correlation: ", round(r, 2)))) +
        geom_tile(color = "white", width = 0.97, height = 0.97) +
        scale_fill_gradient2(low = "#d7263d", high = "#1b58b8", mid = "white", midpoint = 0, limits = c(-1, 1), name = "Corr.") +
        labs(
          title = "Correlation Matrix of Key Variables",
          subtitle = "Correlations among economic, educational, racial, and insurance indicators",
          x = NULL,
          y = NULL
        ) +
        theme_minimal(base_size = 15) +
        theme(
          plot.title = element_text(face = "bold", size = 18),
          plot.subtitle = element_text(size = 14, color = "#6E6E6E"),
          axis.text.x = element_text(angle = 45, hjust = 1, size = 13),
          axis.text.y = element_text(size = 13),
          legend.position = "right",
          panel.grid = element_blank()
        )
      sumVars_clean <- ggplotly(sumVars_clean, tooltip = "text")
      

      
      