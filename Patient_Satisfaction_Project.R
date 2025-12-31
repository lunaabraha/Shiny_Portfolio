####################################### PATIENT SENTIMENT ANALYSIS PROJECT TAB ####################################### 

 # LOAD LIBRARY

  library(tidyverse)
  library(tidytext)
  library(lubridate)
  library(scales)
  library(plotly)
  library(wordcloud)
  library(RColorBrewer)


  # FILE PATH FOR DATA
    data_path <- "projects/Patient Satisfaction Analysis/Data/patient_survey_data_350.csv"
    
  # READ & STORE DATA
      survey_data <- read_csv(data_path)
    

  # AGGREGATING DATA
      
      data_tokens <- survey_data %>%
        unnest_tokens(word, free_text_comment) %>%
        anti_join(stop_words, by = "word") %>%
        filter(!str_detect(word, "^[0-9]+$"), !is.na(word))

      
  # SENTIMENT ANALYSIS ----
      
      bing_sentiments <- get_sentiments("bing")
      
      
      sentiment_data <- data_tokens %>%
        inner_join(bing_sentiments, by = "word") %>%
        count(survey_date, sentiment) %>%
        pivot_wider(names_from = sentiment, values_from = n, values_fill = 0) %>%
        mutate(net_sentiment = positive - negative)


  # SUMMARY STATS FOR STORYTELLING ----

      sentiment_summary <- sentiment_data %>%
        summarise(
          avg_sentiment = round(mean(net_sentiment), 2),
          stdev_sentiment = round(sd(net_sentiment), 2),
          min_sentiment = min(net_sentiment),
          max_sentiment = max(net_sentiment),
          n_timepoints = n()
        )



  # SENTIMENT OVER TIME VISUALIZATION 
      
      sentiment_time_plot <- sentiment_data %>%
        mutate(survey_date = as.Date(survey_date)) %>%
        group_by(month = floor_date(survey_date, "month")) %>%
        summarise(avg_net_sentiment = mean(net_sentiment, na.rm = TRUE)) %>%
        ggplot(aes(x = month, y = avg_net_sentiment)) +
        geom_line(size = 1.2, color = "steelblue") +
        geom_point(color = "darkblue") +
        labs(title = "Sentiment Over Time", x = "Month", y = "Net Sentiment") +
        theme_minimal()
      
      sentiment_time_plotly <- ggplotly(sentiment_time_plot)

      
  # PROVIDER-LEVEL ANALYSIS
      
      sentiment_by_provider <- data_tokens %>%
        inner_join(bing_sentiments, by = "word") %>%
        count(provider_name, sentiment) %>%
        pivot_wider(names_from = sentiment, values_from = n, values_fill = 0) %>%
        mutate(net_sentiment = positive - negative)
      
      provider_sentiment_plot <- ggplot(sentiment_by_provider, aes(x = reorder(provider_name, net_sentiment), y = net_sentiment)) +
        geom_col(fill = "seagreen") +
        coord_flip() +
        labs(title = "Net Sentiment by Provider", x = "Provider", y = "Net Sentiment") +
        theme_minimal()
      
      provider_sentiment_plotly <- ggplotly(provider_sentiment_plot)


  # WORD CLOUD-JUST VIEWING 

      all_words_count <- data_tokens %>%
        count(word, sort = TRUE)
      


# MIGHT ADD IN RMD
     # wordcloud(words = all_words_count$word, freq = all_words_count$n, min.freq = 3, 
     #            max.words = 100, rot.per = 0.25, colors = brewer.pal(8, "Dark2"))



  # EXTRACTING POSITIVE & NEGATIVE WORDS

    top_pos_words <- data_tokens %>%
      inner_join(bing_sentiments, by = "word") %>%
      filter(sentiment == "positive") %>%
      count(word, sort = TRUE) %>%
      top_n(10, n)
    
    top_neg_words <- data_tokens %>%
      inner_join(bing_sentiments, by = "word") %>%
      filter(sentiment == "negative") %>%
      count(word, sort = TRUE) %>%
      top_n(10, n)




