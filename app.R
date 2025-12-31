#
# ShinyApp Portfolio
#
# app.R

library(shiny)
library(plotly)
library(bslib)
library(DT)
library(tidyverse)
library(tidytext)
library(bsicons)
# library(corrr) 

# -------------------------------------------------------------------------
# SOURCING PROJECT SCRIPTS
# - patient satisfaction
# - Socio Econ
# - Interactive Work Personality (removed 4 now)
# -------------------------------------------------------------------------

# Patient Satisfaction Project
source("projects/Patient Satisfaction Analysis/Scripts/Patient_Satisfaction_Project.R")

# Socio-Economic Project
source("projects/Economic & Social project/Scripts/Socio_Economic_Project.R")

# Work Personality (COMMENTED OUT 4 NOW)
# source("projects/Work Personality/Scripts/adventure.R")


# -------------------------------------------------------------------------
# UI
# -------------------------------------------------------------------------

ui <- navbarPage(
  id = "navbarID",
  title = div(
    style = "display: flex; align-items: center;",
    div(
      style = "line-height: 1.1;",
      span("LUNA ABRAHA", style = "font-weight: 800; letter-spacing: 1px; font-size: 18px;"),
      br(),
      span("Data Analyst Portfolio", style = "font-weight: 300; font-size: 12px; opacity: 0.8;")
    )
  ),
  
  # CSS & THEME
  theme = bs_theme(
    version = 5,
    bootswatch = "zephyr", # A very clean, light base theme
    primary = "#4B0082",   # Your signature Indigo
    secondary = "#008080", # Teal for accents
    success = "#198754",
    info = "#0dcaf0",
    base_font = font_google("Lato"),
    heading_font = font_google("Montserrat"),
    "navbar-bg" = "#4B0082" # Forces the top bar to be Indigo
  ),
  
  # MAKING IT CRISPER
  header = tags$head(
    tags$style(HTML("
      /* Navbar */
      .navbar {
        box-shadow: 0 4px 6px -1px rgba(0,0,0,0.1);
        padding: 10px 20px;
      }
      .navbar-brand {
        color: white !important;
      }
      .nav-link {
        color: rgba(255,255,255,0.8) !important;
        font-weight: 500;
        transition: color 0.3s;
      }
      .nav-link:hover, .nav-link.active {
        color: #ffffff !important;
        text-decoration: underline;
        text-underline-offset: 5px;
      }
      
      /* Floating cards*/
      .card {
        border: none;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.05);
        transition: transform 0.2s;
        margin-bottom: 20px;
      }
      .card:hover {
        transform: translateY(-2px); /* Subtle lift effect */
        box-shadow: 0 8px 16px rgba(0,0,0,0.1);
      }
      .card-header {
        background-color: white;
        border-bottom: 1px solid #f0f0f0;
        font-weight: 700;
        color: #4B0082;
        font-size: 1.1rem;
      }
      
      /* KPI Box Styling */
      .value-box {
        border-radius: 12px !important;
        box-shadow: 0 4px 6px rgba(0,0,0,0.1);
      }
      .value-box-title {
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        font-size: 0.9rem;
      }
      .value-box-value {
        font-weight: 800;
      }
      
      /* Global Background */
      body {
        background-color: #F8F9FA; /* Soft Grey, not white */
        padding-top: 80px; /* Space for the fixed navbar */
      }
      
      /* Base footer quote */
      .footer-quote {
        margin-top: 60px;
        padding-top: 18px;
        text-align: center;
        font-style: italic;
        font-size: 0.92rem;
        color: rgba(80, 80, 80, 0.75);
        opacity: 0;                      /* start hidden */
        transform: translateY(10px);     /* start slightly down */
        transition: opacity 900ms ease, transform 900ms ease;
      }
      
      /* When it becomes visible */
      .footer-quote.in-view {
        opacity: 1;
        transform: translateY(0);
      }
      
      /* Attribution line */
      .footer-quote span {
        display: block;
        margin-top: 6px;
        font-style: normal;
        font-size: 0.82rem;
        color: rgba(120, 120, 120, 0.75);
      }
      
      /* --- Subtle variations per section --- */
      
      /* Home: slightly brighter, soft indigo divider */
      .footer-quote--home {
        border-top: 1px solid rgba(75, 0, 130, 0.12);
        color: rgba(255, 255, 255, 0.85);          /* works if on dark background; if on light, see note below */
      }
      .footer-quote--home span {
        color: rgba(255, 255, 255, 0.70);
      }
      
      /* Projects: indigo accent divider */
      .footer-quote--project {
        border-top: 1px solid rgba(75, 0, 130, 0.10);
      }
      
      /* Socio: teal accent divider */
      .footer-quote--socio {
        border-top: 1px solid rgba(0, 128, 128, 0.12);
      }
      
      /* Contact: slightly more “poetic” feel */
      .footer-quote--contact {
        border-top: 1px solid rgba(0, 0, 0, 0.08);
        letter-spacing: 0.1px;
      }
    ")),
    
   # FADING SCROLL QUOTES
        tags$script(HTML("
            document.addEventListener('DOMContentLoaded', function () {
              const targets = document.querySelectorAll('.footer-quote');
          
              if (!('IntersectionObserver' in window)) {
                // Fallback: just show them
                targets.forEach(el => el.classList.add('in-view'));
                return;
              }
          
              const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                  if (entry.isIntersecting) {
                    entry.target.classList.add('in-view');
                    observer.unobserve(entry.target); // animate once
                  }
                });
              }, { threshold: 0.15 });
          
              targets.forEach(el => observer.observe(el));
            });
        ")),
    ),
  
  # --- FIRST TAB: HOME ---
  tabPanel(
    "Home",
    
    # ---------------------------
    # Top Section (Hero + Resume + About)
    # ---------------------------
    fluidRow(
      column(
        12,
        
        # HERO
        div(
          style = "background: linear-gradient(135deg, #4B0082 0%, #6A0DAD 100%); padding: 60px; border-radius: 15px; color: white; margin-bottom: 30px; text-align: center; box-shadow: 0 10px 20px rgba(75, 0, 130, 0.2);",
          h1("Hi, I'm Luna!"),
          p(
            "A data analyst with 5+ years of experience, guided by a curiosity-driven mindset focused on making complex data clear, reliable and useful for real decision making.",
            style = "font-size: 18px; max-width: 700px; margin: 20px auto;"
          )
        ),
        
        # RESUME
        div(
          style = "padding: 40px 20px; text-align: center;",
          h3("Download My Resume"),
          downloadButton("download_resume", "Download Resume", class = "btn-primary")
        ),
        
        # ABOUT ME (center section, left-aligned readable paragraphs)
        div(
          style = "padding: 60px 20px; text-align: center;",
          h3("About Me", style = "margin-bottom: 25px;"),
          
          div(
            style = "max-width: 850px; margin: 0 auto; line-height: 1.8; text-align: left;",
            
            tags$p(
              style = "font-size: 1.05rem; color: #444; margin-bottom: 18px;",
              "Most of my work focuses on building ",
              tags$strong("automated workflows"),
              ", cleaning and validating ",
              tags$strong("large datasets"),
              ", and creating dashboards and reports that help teams and affiliates make better decisions with confidence and clarity."
            ),
            
            tags$p(
              style = "font-size: 1.05rem; color: #444; margin-bottom: 18px;",
              "I currently work heavily with ",
              tags$strong("R / Shiny, SQL, and Salesforce"),
              ", supporting everything from ",
              tags$strong("analytics pipelines and reporting automation"),
              " to affiliate support, survey-based research, and outcome tracking. ",
              "I’ve spent years working with real production data, which has taught me how important ",
              tags$strong("accuracy, structure, and reliability"),
              " are—especially when data is used to guide meaningful decisions."
            ),
            
            tags$p(
              style = "font-size: 1.05rem; color: #444; margin-bottom: 18px;",
              "Problem solving is how I naturally engage with the world. Through studying ",
              tags$strong("Mathematics and Philosophy"),
              ", I learned to pair logical structure with thoughtful reasoning, which continues to shape how I approach analytical work. ",
              "Data analytics became a natural fit for me—it’s a space where ",
              tags$strong("curiosity, logic, and careful questioning"),
              " come together."
            ),
            
            tags$p(
              style = "font-size: 1.05rem; color: #444; margin-bottom: 0;",
              "I’m inherently ",
              tags$strong("curious and solution-minded"),
              ". I approach problems by asking thoughtful questions, exploring patterns, and looking for clarity beneath complexity. ",
              "That habit of inquiry carries through everything I build, from ",
              tags$strong("automated pipelines"),
              " to ",
              tags$strong("visual tools designed to make insight easier to access and act on"),
              "."
            )
          )
        )
      )
    ),
    
    # ---------------------------
    # Skill Cards
    # ---------------------------
    fluidRow(
      column(
        4,
        div(
          class = "card",
          style = "padding: 30px; text-align: center; height: 100%;",
          bs_icon("database", size = "3rem", style = "color: #4B0082; margin-bottom: 15px;"),
          h4("Data Analysis", style = "color: #4B0082; font-weight: bold;"),
          p(
            "Expertise in R, Python, and SQL. I clean, merge, and analyze large datasets to uncover trends.",
            style = "color: #666;"
          )
        )
      ),
      column(
        4,
        div(
          class = "card",
          style = "padding: 30px; text-align: center; height: 100%;",
          bs_icon("graph-up", size = "3rem", style = "color: #008080; margin-bottom: 15px;"),
          h4("Visualization", style = "color: #008080; font-weight: bold;"),
          p(
            "Creating interactive dashboards in Shiny, Tableau, and Power BI that tell a clear story.",
            style = "color: #666;"
          )
        )
      ),
      column(
        4,
        div(
          class = "card",
          style = "padding: 30px; text-align: center; height: 100%;",
          bs_icon("file-earmark-text", size = "3rem", style = "color: #D2691E; margin-bottom: 15px;"),
          h4("Reporting", style = "color: #D2691E; font-weight: bold;"),
          p(
            "Automating reporting workflows using RMarkdown and Quarto to save time and reduce errors.",
            style = "color: #666;"
          )
        )
      )
    ),
    
    br(),
    
    # ---------------------------
    # FOOTER QUOTE
    # ---------------------------
    div(
      class = "footer-quote footer-quote--home",
      style = "color: rgba(80,80,80,0.75); border-top: 1px solid rgba(75,0,130,0.10);",
      HTML("“To know what we do not know is a kind of wisdom.”"),
      span("— Socrates")
    ),
    
    hr(),
    p("© 2024 Luna Abraha", style = "text-align: center; color: #aaa; font-size: 0.9rem;")
  ),
  
  
  # --- SECOND TAB: PATIENT SATISFACTION ---
  tabPanel(
    "Patient Satisfaction",
    page_fillable(
      
      # ---------------------------------------------------------------------
      # EXPLANATION 
      # ---------------------------------------------------------------------
      card(
        card_header("Patient Satisfaction & Sentiment Analysis"),
        card_body(
          tags$div(
            style = "max-width: 1050px;",
            tags$p(
              style = "font-size: 1.05rem; color: #444;",
              "This project analyzes free-text patient survey responses to measure satisfaction trends, ",
              "identify recurring themes, and compare performance across providers and clinics. ",
              "Using natural language processing (NLP), each comment is scored for sentiment ",
              "to surface patterns that are not visible in structured survey fields alone."
            ),
            tags$hr(),
            tags$h5("What This Analysis Helps Answer", style = "color: #4B0082; font-weight: 700;"),
            tags$ul(
              tags$li("Are patient experiences improving or declining over time?"),
              tags$li("Which providers consistently receive stronger or weaker sentiment?"),
              tags$li("What language patients most often associate with positive or negative experiences?"),
              tags$li("Where operational or communication issues may exist.")
            ),
            tags$hr(),
            tags$h5("Methodology Notes", style = "color: #4B0082; font-weight: 700;"),
            tags$ul(
              tags$li("Free-text comments are tokenized and scored using the Bing sentiment lexicon."),
              tags$li("Net sentiment score = positive − negative word counts."),
              tags$li("This is a lightweight NLP approach intended for trend detection, not clinical diagnosis."),
              tags$li("Results should be interpreted directionally rather than as absolute scores.")
            )
          )
        )
      ),
      
      # ---------------------------------------------------------------------
      # KPI Cards
      # ---------------------------------------------------------------------
      layout_columns(
        fill = FALSE,
        
        value_box(
          title = "Avg Sentiment Score (per comment)",
          value = textOutput("kpi_avg_sentiment"),
          showcase = bs_icon("emoji-smile"),
          theme = "primary",
          p(
            "Computed as (positive − negative words) per comment",
            style = "font-size: 0.8rem; opacity: 0.7; margin: 0;"
          )
        ),
        
        value_box(
          title = "Total Comments",
          value = textOutput("kpi_total_comments"),
          showcase = bs_icon("chat-quote"),
          style = "background-color: #008080 !important; color: white;"
        ),
        
        value_box(
          title = "Highest Avg Sentiment Provider",
          value = textOutput("kpi_top_provider"),
          showcase = bs_icon("trophy"),
          theme = "success",
          p(
            "Among providers with sufficient comment volume",
            style = "font-size: 0.8rem; opacity: 0.7; margin: 0;"
          )
        )
      ),
      
      # ---------------------------------------------------------------------
      # Main Dashboard Area (Sidebar + Trend)
      # ---------------------------------------------------------------------
      layout_sidebar(
        sidebar = sidebar(
          title = "Filters",
          class = "bg-light",
          selectInput(
            "clinic_filter",
            "Select Clinic Location:",
            choices = c("All Clinics", unique(survey_data$clinic_location)),
            selected = "All Clinics"
          ),
          p("Filter by clinic location to update all charts.", style = "font-size: 0.9rem; color: #666;"),
          hr(),
          p("Methodology: Lexicon-based NLP sentiment scoring (Bing).", style = "font-size: 0.8rem; color: #999;")
        ),
        
        card(
          card_header("Sentiment Trend Over Time"),
          plotlyOutput("plot_trend", height = "300px"),
          p(
            "Shows net sentiment over time; smoothing highlights the overall direction.",
            style = "font-size: 0.85rem; color: #777; margin: 10px 0 0 0;"
          )
        )
      ),
      
      # ---------------------------------------------------------------------
      # Bottom Row 
      # ---------------------------------------------------------------------
      layout_columns(
        col_widths = c(6, 3, 3),
        
        card(
          card_header("Net Sentiment by Provider"),
          plotlyOutput("plot_provider", height = "400px"),
          p(
            "Providers shown meet a minimum comment volume threshold to reduce noise from small samples.",
            style = "font-size: 0.85rem; color: #777; margin: 10px 0 0 0;"
          )
        ),
        
        card(
          card_header("Common Positive Themes"),
          DTOutput("table_pos"),
          p(
            "Frequently occurring words in positive-scored comments (after stop-word removal).",
            style = "font-size: 0.85rem; color: #777; margin: 10px 0 0 0;"
          )
        ),
        
        card(
          card_header("Common Negative Themes"),
          DTOutput("table_neg"),
          p(
            "Frequently occurring words in negative-scored comments (after stop-word removal).",
            style = "font-size: 0.85rem; color: #777; margin: 10px 0 0 0;"
          )
        )
      )
    )
  ),


  # --- THIRD TAB: SOCIO-ECONOMIC ANALYSIS ---
  tabPanel(
    "Socio-Economic",
    page_fillable(
      
      # ---------------------------
      # Narrative
      # ---------------------------
      card(
        card_header("Socioeconomic Conditions & Insurance Coverage (State-Level, 2022)"),
        card_body(
          tags$div(
            style = "max-width: 1100px;",
            
            tags$p(
              style = "font-size: 1.05rem; color: #444;",
              "This dashboard explores how economic and educational conditions relate to ",
              tags$strong("uninsured rates"),
              " across U.S. states using 2022 Census (ACS) estimates. ",
              "The goal is to highlight ",
              tags$strong("structural patterns"),
              " that help explain why some states consistently experience higher insurance gaps than others."
            ),
            
            tags$hr(),
            
            tags$h5("Key Takeaways", style = "color: #4B0082; font-weight: 800;"),
            tags$ul(
              style = "font-size: 1rem; color: #444; line-height: 1.6;",
              tags$li(tags$strong("Income is protective:"), " states with higher median household income tend to have lower uninsured rates."),
              tags$li(tags$strong("Education is protective:"), " higher bachelor's attainment is associated with lower uninsured rates and less variability."),
              tags$li(tags$strong("Poverty is a risk factor:"), " states with higher poverty rates tend to show higher uninsured rates.")
            ),
            
            tags$hr(),
            
            tags$h5("How to Use This Dashboard", style = "color: #4B0082; font-weight: 800;"),
            tags$p(
              style = "font-size: 1rem; color: #444;",
              "Use the selector in the left sidebar to compare uninsured rates against different socioeconomic drivers. ",
              "Hover over points to view state labels and identify high-performing or high-risk states."
            ),
            
            tags$hr(),
            
            tags$h5("What We’re Inferring (and What We’re Not)", style = "color: #4B0082; font-weight: 800;"),
            tags$ul(
              style = "font-size: 0.98rem; color: #555; line-height: 1.6;",
              tags$li(tags$strong("We are inferring association:"), " these variables move together across states (consistent, interpretable patterns)."),
              tags$li(tags$strong("We are NOT claiming causation:"), " this is cross-sectional (one year) and state-level—correlation does not prove cause and effect."),
              tags$li(tags$strong("Aggregation caution:"), " state averages can mask within-state disparities (e.g., county-level or subgroup differences).")
            ),
            
            tags$p(
              style = "font-size: 0.9rem; color: #777; margin-top: 10px;",
              tags$em("Data source: U.S. Census Bureau, American Community Survey (ACS) 5-year estimates, 2022.")
            )
          )
        )
      ),
      
      # KPI Cards
      layout_columns(
        fill = FALSE,
        value_box(
          title = "National Avg Uninsured",
          value = textOutput("kpi_avg_uninsured"),
          showcase = bs_icon("heart-pulse"),
          theme = "danger" # Red/Pink for alerts
        ),
        value_box(
          title = "National Median Income",
          value = textOutput("kpi_med_income"),
          showcase = bs_icon("currency-dollar"),
          style = "background-color: #4B0082 !important; color: white;"
        ),
        value_box(
          title = "Lowest Uninsured Rate",
          value = textOutput("kpi_best_state"),
          p(textOutput("kpi_best_state_name")),
          showcase = bs_icon("shield-check"),
          theme = "success"
        )
      ),
      
      # ---------------------------
      # Interactive Analysis
      # ---------------------------
      layout_sidebar(
        sidebar = sidebar(
          title = "Drivers of Insurance",
          selectInput(
            "socio_x_var",
            "Compare Uninsured Rate vs:",
            choices = c(
              "Median Income" = "Median_Income",
              "Poverty Rate" = "Percent_Poverty",
              "Bachelor's Degree %" = "Percent_Bachelors"
            ),
            selected = "Median_Income"
          ),
          hr(),
          p("Hover over points to see state info.")
        ),
        
        card(
          card_header("State-Level Drivers of Uninsurance (Interactive)"),
          card_body(
            plotlyOutput("socio_scatter_plot", height = "420px"),
            tags$p(
              style = "font-size: 0.9rem; color: #777; margin-top: 10px;",
              "Each point is a U.S. state. The trend line shows the overall direction of association across states."
            )
          )
        )
      ),
      
      # FOOTER QUOTE
        div(
          class = "footer-quote footer-quote--socio",
          HTML("“Knowledge is power.”"),
          span("Scientia potentia est")
        )
    )
  ),
  
  
  # --- CONTACT ---
    tabPanel("Contact",
             fluidRow(
               column(8, offset = 2,
                      div(class = "card", style = "padding: 60px; margin-top: 50px; text-align: center;",
                          h2("Contact Me", style = "color: #4B0082; font-weight: 800;"),
                          p("Open to data analyst roles.", style = "font-size: 1.1rem; color: #666;"),
                          br(),
                          div(style = "display: flex; justify-content: center; gap: 20px;",
                              a(href = "mailto:lunaabraha@gmail.com", class = "btn btn-primary", style = "border-radius: 30px; padding: 10px 30px;", "Email Me"),
                              a(href = "https://www.linkedin.com/in/luna-a000818167", class = "btn btn-outline-dark", style = "border-radius: 30px; padding: 10px 30px;", "LinkedIn"),
                              a(href = "#", class = "btn btn-outline-dark", style = "border-radius: 30px; padding: 10px 30px;", "GitHub-pending updated uploads")
                          )
                      )
               )
             ),
             
             # ✅ Footer quote (Contact variation + fades in on scroll)
             div(
               class = "footer-quote footer-quote--contact",
               HTML("“What happens to possibility when it waits?”"),
               span("— inspired by A Dream Deferred")
             )
      )
  
)

# -------------------------------------------------------------------------
# SERVER
# -------------------------------------------------------------------------

server <- function(input, output, session) {
  
  # =======================================================
  # LOGIC FOR TAB 2: PATIENT SATISFACTION
  # =======================================================
  
  # Reactive Data Filter
  filtered_data <- reactive({
    data <- survey_data
    if (input$clinic_filter != "All Clinics") {
      data <- data %>% filter(clinic_location == input$clinic_filter)
    }
    return(data)
  })
  
  # Reactive NLP Processing
  nlp_data <- reactive({
    data <- filtered_data()
    tokens <- data %>%
      unnest_tokens(word, free_text_comment) %>%
      anti_join(stop_words, by = "word") %>%
      filter(!str_detect(word, "^[0-9]+$"))
    
    bing <- get_sentiments("bing")
    sentiment_joined <- tokens %>%
      inner_join(bing, by = "word")
    
    list(tokens = tokens, sentiment = sentiment_joined)
  })
  
  # KPI Outputs
  output$kpi_avg_sentiment <- renderText({
    req(nlp_data())
    sents <- nlp_data()$sentiment
    counts <- sents %>% count(sentiment) %>% spread(sentiment, n, fill = 0)
    if(nrow(counts) == 0) return("0")
    score <- (sum(counts$positive) - sum(counts$negative)) / nrow(filtered_data())
    round(score, 2)
  })
  
  output$kpi_total_comments <- renderText({
    nrow(filtered_data())
  })
  
  output$kpi_top_provider <- renderText({
    data <- filtered_data()
    
    provider_scores <- data %>%
      select(provider_name, free_text_comment) %>%
      unnest_tokens(word, free_text_comment) %>%
      inner_join(get_sentiments("bing"), by = "word") %>%
      count(provider_name, sentiment) %>%
      pivot_wider(names_from = sentiment, values_from = n, values_fill = 0) %>%
      mutate(
        total_words = positive + negative,
        net = positive - negative,
        avg_sentiment = ifelse(total_words == 0, NA, net / total_words)
      ) %>%
      filter(total_words >= 5) %>%          # minimum volume threshold
      arrange(desc(avg_sentiment))
    
    if (nrow(provider_scores) > 0) provider_scores$provider_name[1] else "N/A"
  })
  
  
  # Chart Outputs
  output$plot_trend <- renderPlotly({
    sents <- nlp_data()$sentiment
    data <- filtered_data()
    daily_sentiment <- data %>%
      select(survey_date, free_text_comment) %>%
      unnest_tokens(word, free_text_comment) %>%
      inner_join(get_sentiments("bing"), by = "word") %>%
      count(survey_date, sentiment) %>%
      pivot_wider(names_from = sentiment, values_from = n, values_fill = 0) %>%
      mutate(net_sentiment = positive - negative)
    
    p <- ggplot(daily_sentiment, aes(x = survey_date, y = net_sentiment)) +
      geom_line(color = "grey") +
      geom_point(aes(color = net_sentiment > 0), size = 2) +
      geom_smooth(method = "loess", se = FALSE, color = "#4B0082") + 
      scale_color_manual(values = c("red", "seagreen")) +
      theme_minimal() +
      labs(x = "Date", y = "Net Sentiment") +
      theme(legend.position = "none")
    
    ggplotly(p)
  })
  
  output$plot_provider <- renderPlotly({
    data <- filtered_data()
    
    provider_scores <- data %>%
      select(provider_name, free_text_comment) %>%
      unnest_tokens(word, free_text_comment) %>%
      inner_join(get_sentiments("bing"), by = "word") %>%
      count(provider_name, sentiment) %>%
      pivot_wider(names_from = sentiment, values_from = n, values_fill = 0) %>%
      mutate(
        total_words = positive + negative,
        net_sentiment = positive - negative
      ) %>%
      filter(total_words >= 5)
    
    p <- ggplot(provider_scores, aes(
      x = reorder(provider_name, net_sentiment),
      y = net_sentiment,
      fill = net_sentiment > 0
    )) +
      geom_col() +
      coord_flip() +
      theme_minimal() +
      labs(
        x = "",
        y = "Net Sentiment (Positive − Negative Words)",
        fill = "Overall"
      ) +
      theme(legend.position = "none")
    
    ggplotly(p)
  })
  
  
  # Table Outputs
  output$table_pos <- renderDT({
    req(nlp_data())
    nlp_data()$sentiment %>%
      filter(sentiment == "positive") %>%
      count(word, sort = TRUE) %>%
      head(10) %>%
      datatable(options = list(dom = 't', pageLength = 5), rownames = FALSE)
  })
  
  output$table_neg <- renderDT({
    req(nlp_data())
    nlp_data()$sentiment %>%
      filter(sentiment == "negative") %>%
      count(word, sort = TRUE) %>%
      head(10) %>%
      datatable(options = list(dom = 't', pageLength = 5), rownames = FALSE)
  })
  
  # =======================================================
  # LOGIC FOR TAB 3: SOCIO-ECONOMIC
  # =======================================================

  # 1) KPI Outputs ------------------------------------------------------------
  
  output$kpi_avg_uninsured <- renderText({
    req(data_clean)
    paste0(round(mean(data_clean$Percent_Uninsured, na.rm = TRUE), 1), "%")
  })
  
  output$kpi_med_income <- renderText({
    req(data_clean)
    paste0("$", format(round(median(data_clean$Median_Income, na.rm = TRUE), 0), big.mark = ","))
  })
  
  output$kpi_best_state <- renderText({
    req(data_clean)
    best <- data_clean %>% arrange(Percent_Uninsured) %>% slice(1)
    paste0(round(best$Percent_Uninsured, 1), "%")
  })
  
  output$kpi_best_state_name <- renderText({
    req(data_clean)
    best <- data_clean %>% arrange(Percent_Uninsured) %>% slice(1)
    best$State
  })
  
  # 2) Interactive Scatter Plot ----------------------------------------------
  
  output$socio_scatter_plot <- renderPlotly({
    req(data_clean)
    req(input$socio_x_var)
    
    # Map internal column name -> human label (for axis + tooltips)
    x_label <- dplyr::case_when(
      input$socio_x_var == "Median_Income"     ~ "Median Household Income (USD)",
      input$socio_x_var == "Percent_Poverty"   ~ "Percent Below Poverty Line",
      input$socio_x_var == "Percent_Bachelors" ~ "Percent with Bachelor's Degree or Higher",
      TRUE ~ input$socio_x_var
    )
    
    x_sym <- rlang::sym(input$socio_x_var)
    
    p <- ggplot(
      data_clean,
      aes(
        x = !!x_sym,
        y = Percent_Uninsured,
        text = paste0(
          "<b>", State, "</b><br>",
          x_label, ": ", ifelse(
            input$socio_x_var == "Median_Income",
            paste0("$", format(round(!!x_sym, 0), big.mark = ",")),
            paste0(round(!!x_sym, 1), "%")
          ),
          "<br>% Uninsured: ", round(Percent_Uninsured, 1), "%"
        )
      )
    ) +
      geom_point(color = "#2b7bb9", size = 3.5, alpha = 0.85) +
      geom_smooth(method = "lm", se = FALSE, color = "#ff7f0e", linewidth = 1.2, alpha = 0.7) +
      theme_minimal(base_size = 14) +
      labs(
        title = "Uninsured Rate vs. Socioeconomic Conditions (2022)",
        subtitle = "Explore state-level associations (not causal effects).",
        x = x_label,
        y = "Percent Uninsured"
      )
    
    plotly::ggplotly(p, tooltip = "text")
  })
  
  
  # =======================================================
  # HOME PAGE INTERACTIONS
  # =======================================================
  
  # 1. Download Resume Logic 
  output$download_resume <- downloadHandler(
    filename = function() {
      "Luna_Abraha_Resume.pdf" # The name the user sees when downloading
    },
    content = function(file) {
      file.copy("www/Luna Abraha Resume.pdf", file) 
    }
  )
  
  # 2. Logic for Home Button Redirect
  observeEvent(input$go_portfolio, {
    updateNavbarPage(session, "navbarID", selected = "Patient Satisfaction")
  })
}

# Run the application 
shinyApp(ui = ui, server = server)