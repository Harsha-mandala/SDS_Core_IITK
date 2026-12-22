library(shiny)
library(shinythemes)
library(rlist)
library(ggplot2)

#Loading required Data
x <- readRDS("../Data/Team_Data.RData")
u <- readRDS("../Data/Team_Spends.RData")
pu <- readRDS("../Data/Player_Data_Modified.RData")


#Names of all the teams that have played in the Premier League from 2000-2023.
c <- character(0)
for(i in 1:24){
  k <- as.data.frame(x[[i]])
  for(j in 1:20){
    if(k$Squad[j] %in% c){
    }
    else{
      c <- append(c,k$Squad[j])
    }
  }
}

#Names of all the players that have played in the Premier League from 2000-2023.
pc <- character(0)
for(i in 1:24){
  k <- as.data.frame(pu[[i]])
  for(j in 1:length(k$Player)){
    if(k$Nation[j] %in% pc){
    }
    else{
      pc <- append(pc, k$Nation[j])
    }
  }
}
pc <- unique(pc)


#Assigning color to every team according to their Jersey color.
team_colors <- c(
  "Arsenal" = "red",
  "Manchester City" = "skyblue",
  "Aston Villa" = 'maroon',
  "Newcastle Utd" = 'gray',
  "Manchester Utd" = 'red',
  "West Ham" = 'maroon',
  "Crystal Palace" = 'blue1',
  "Brighton" = "skyblue",
  "Bournemouth" = 'black',
  "Fulham" = 'gray',
  "Everton" = "darkblue",
  "Brentford" = 'pink',
  "Nott'ham Forest" = 'red',
  "Luton Town" = 'orange',
  "Burnley" = 'maroon',
  "Sheffield Utd" = 'red',
  "Leicester City" = 'blue2',
  "Leeds United" = 'yellow',
  "Southampton" = 'red',
  "Watford" = 'yellow',
  "Norwich City" = 'yellowgreen',
  "West Brom" = 'blue3',
  "Cardiff City" = 'lightblue',
  "Huddersfield" = 'gray',
  "Swansea City" = 'black',
  "Stoke City" = 'red',
  "Hull City" = 'orange',
  "Middlesbrough" = 'red',
  "Sunderland" = 'pink',
  "QPR" = 'blue1',
  "Wigan Athletic" = 'blue',
  "Reading" = 'blue',
  "Bolton" = 'lightblue',
  "Blackburn" = 'black',
  "Birmingham City" = 'blue',
  "Blackpool" = 'black',
  "Portsmouth" = 'blue',
  "Derby County" = 'gray',
  "Charlton Ath" = 'red',
  "Ipswich Town" = 'blue',
  "Coventry City" = 'blue',
  "Bradford City" = 'brown',
  "Wolves" = "yellow",
  "Liverpool" = "darkred",
  "Chelsea" = "blue4",
  "Tottenham" = "gray"
)


#Assigning same team names (As data has been scraped from 2 different websites).
team_names <- c(
  "Arsenal FC" = "Arsenal",
  "Manchester City" = "Manchester City",
  "Aston Villa" = "Aston Villa",
  "Newcastle United" = "Newcastle Utd",
  "Manchester United" = "Manchester Utd",
  "West Ham United" = "West Ham",
  "Crystal Palace" = "Crystal Palace",
  "Brighton & Hove Albion" = "Brighton",
  "AFC Bournemouth" = "Bournemouth",
  "Fulham FC" = "Fulham",
  "Everton FC" = "Everton",
  "Brentford FC" = "Brentford",
  "Nottingham Forest" = "Nott'ham Forest",
  "Luton Town" = "Luton Town",
  "Burnley FC" = "Burnley",
  "Sheffield United" = "Sheffield Utd",
  "Leicester City" = "Leicester City",
  "Leeds United" = "Leeds United",
  "Southampton FC" = "Southampton",
  "Watford FC" = "Watford",
  "Norwich City" = "Norwich City",
  "West Bromwich Albion" = "West Brom",
  "Cardiff City" = "Cardiff City",
  "Huddersfield Town" = "Huddersfield",
  "Swansea City" = "Swansea City",
  "Stoke City" = "Stoke City",
  "Hull City" = "Hull City",
  "Middlesbrough FC" = "Middlesbrough",
  "Sunderland AFC" = "Sunderland",
  "Queens Park Rangers" = "QPR",
  "Wigan Athletic" = "Wigan Athletic",
  "Reading FC" = "Reading",
  "Bolton Wanderers" = "Bolton",
  "Blackburn Rovers" = "Blackburn",
  "Birmingham City" = "Birmingham City",
  "Blackpool FC" = "Blackpool",
  "Portsmouth FC" = "Portsmouth",
  "Derby County" = "Derby County",
  "Charlton Athletic" = "Charlton Ath",
  "Ipswich Town" = "Ipswich Town",
  "Coventry City" = "Coventry City",
  "Bradford City" = "Bradford City",
  "Wolverhampton Wanderers" = "Wolves",
  "Liverpool FC" = "Liverpool",
  "Chelsea FC" = "Chelsea",
  "Tottenham Hotspur" = "Tottenham"
)


#Converting team names from 1 format to another.
xch = 1
while(xch <= 47){
  for(j in 1:20){
    u[[xch]][j] =  team_names[u[[xch]][j]]
  }
  xch = xch + 2
}


#UI Page
ui <- fluidPage(theme = shinytheme("slate"),
  #Adding Navbar
  navbarPage(
    title = div(
      "Premier League Stats"
    ),

    #Tab-1
    tabPanel("Permier Leage Team Stats",
             title = "Team Stats",
             sidebarLayout(
               sidebarPanel(

                 #Selecting a team.
                 selectInput(inputId = "team",
                             label = "Select team:",
                             choices = c,
                             selected = "Arsenal"),

                 #Selecting which stat to show.
                 selectInput(inputId = "graph1",
                             label = "Select Statistic",
                             choices = c("Wins","Losses","Position", "Points","Goal Difference"),
                             selected = "Wins")
               ),
               mainPanel(
                 #Header
                 h2("Stats"),

                 #Team stats in tabular form.
                 tableOutput("tab1"),

                 #Plot of the selected statistic.
                 plotOutput("plot1"),

                 #Plot of the Finish position vs Money spent.
                 plotOutput("plot3")
               )
             )
    ),

    #Tab-2
    tabPanel("Tables over the Years",
             title = "Premier League Table",
             sidebarLayout(
              sidebarPanel(

                #Select year whose PL table has to be viewed.
                selectInput(inputId = "year",
                            label = "Select Season",
                            choices = c(2000:2023),
                            selected = 2000)
              ),
              mainPanel(

                #PL Table for the selected Year.
                tableOutput("tab2"),
                
                #Money spent vs Finish position for the selected Year.
                plotOutput("plotTest")
              )
             )
            ),

    #Tab-3
    tabPanel("Team Comparisions",
             title = "Compare Team Stats",
             sidebarLayout(
               sidebarPanel(
                 
                 #1st team in the comparision.
                 selectInput(inputId = "team1",
                             label = "Team 1:",
                             choices = c,
                             selected = "Manchester City"),

                 #2nd team in the comparision.
                 selectInput(inputId = "team2",
                             label = "Team 2:",
                             choices = c,
                             selected = "Liverpool"),

                 #Stat to be compared.
                 selectInput(inputId = "graph2",
                             label = "Select Statistic",
                             choices = c("Wins","Losses","Position", "Points","Goal Difference"),
                             selected = "Wins")
               ),
               mainPanel(

                 #Shows "Team1 vs Team2"
                 textOutput("text1"),

                 #Tabular format of their comparisions.
                 tableOutput("tab3"),

                 #PLot format of their comparision of selected Stat.
                 plotOutput("plot2")
               )
             )
          ),

    #Tab-4
    tabPanel("Player Comparisions",
             title = "Compare Player Stats",
             sidebarLayout(
               sidebarPanel(

                 #As the dataset of players is too huge, we try to sort them by their countries, Hence we use the Country Filter

                 #Country of Player1
                 selectInput(inputId = "cont1",
                             label = "Select Country of Player 1:",
                             choices = pc,
                             selected = " NED"),

                 #Player1
                 selectInput(inputId = "player1",
                             label = "Choose a Player:",
                             choices = NULL),

                 #Years in which we want to see the stats of Player1
                 sliderInput(inputId = "year1",
                             label = "Choose Years:",
                             min = 2000,
                             max = 2023,
                             value = c(2000,2023),
                             step = 1),

                 #Country of Player2
                 selectInput(inputId = "cont2",
                             label = "Select Country of Player 2:",
                             choices = pc,
                             selected = " POR"),

                 #Player2
                 selectInput(inputId = "player2",
                             label = "Choose a Player:",
                             choices = NULL),

                 #Years in which we want to see the stats of Player2
                 sliderInput(inputId = "year2",
                             label = "Choose Years:",
                             min = 2000,
                             max = 2023,
                             value = c(2000,2023),
                             step = 1)
               ),
               mainPanel(

                 #Shows "Player 1 vs Player 2"
                 textOutput("text2"),

                 #Tabular comparision
                 tableOutput("tab4")
               )
             )
        )
  )
  
)


#Server
server<-function(input,output,session){

  #Showing only the players from chosen country in "Select Player" Select box in Tab-4
  pc <- unique(pc)
  observe({
    sel_cont <- input$cont1
    pc <- character(0)
    for(i in 1:24){
      k <- as.data.frame(pu[[i]])
      for(j in 1:length(k$Player)){
        if(k$Nation[j] == sel_cont){
          pc <- append(pc, k$Player[j])
        }
      }
    }
    updateSelectInput(session, "player1", choices = pc)
  })
  observe({
    sel_cont <- input$cont2
    pc <- character(0)
    for(i in 1:24){
      k <- as.data.frame(pu[[i]])
      for(j in 1:length(k$Player)){
        if(k$Nation[j] == sel_cont){
          pc <- append(pc, k$Player[j])
        }
      }
    }
    updateSelectInput(session, "player2", choices = pc)
  })
  output$text2 <- renderText({
    paste(input$player1,"vs",input$player2,sep = " ")
  })


  #Making a dataframe of all the required stats and returning it.
  output$tab4 <- renderTable({
    t1 <- as.numeric(input$year1[1])-1999
    t2 <- as.numeric(input$year1[2]) - 1999
    gapyr <- numeric(5)
    mat_p1 <- 0
    min_p1 <- 0
    for(i in t1:t2){
      j <- as.data.frame(pu[[i]])
      if(input$player1 %in% j$Player){
        gapyr[1] <- gapyr[1] + sum(as.numeric(j$Goals[input$player1 == j$Player]))
        gapyr[2] <- gapyr[2] + sum(as.numeric(j$Assists[input$player1 == j$Player]))
        gapyr[3] <- gapyr[3] + sum(as.numeric(j$'Penalty Kicks'[input$player1 == j$Player]))
        gapyr[4] <- gapyr[4] + sum(as.numeric(j$'Yellow Cards'[input$player1 == j$Player]))
        gapyr[5] <- gapyr[5] + sum(as.numeric(j$'Red Cards'[input$player1 == j$Player]))
        mat_p1 <- mat_p1 + sum(as.numeric(j$'MP'[input$player1 == j$Player]))
        min_p1 <- min_p1 + sum(as.numeric(j$'Mins'[input$player1 == j$Player]))
      }
    }
    t11 <- as.numeric(input$year2[1])-1999
    t21 <- as.numeric(input$year2[2]) - 1999
    gapyr2 <- numeric(5)
    mat_p2 <- 0
    min_p2 <- 0
    for(i in t11:t21){
      j <- as.data.frame(pu[[i]])
      if(input$player2 %in% j$Player){
        gapyr2[1] <- gapyr2[1] + as.numeric(j$Goals[input$player2 == j$Player])
        gapyr2[2] <- gapyr2[2] + as.numeric(j$Assists[input$player2 == j$Player])
        gapyr2[3] <- gapyr2[3] + as.numeric(j$'Penalty Kicks'[input$player2 == j$Player])
        gapyr2[4] <- gapyr2[4] + as.numeric(j$'Yellow Cards'[input$player2 == j$Player])
        gapyr2[5] <- gapyr2[5] + as.numeric(j$'Red Cards'[input$player2 == j$Player])
        mat_p2 <- mat_p2 + sum(as.numeric(j$'MP'[input$player2 == j$Player]))
        min_p2 <- min_p2 + sum(as.numeric(j$'Mins'[input$player2 == j$Player]))
      }
    }
    dt <- data.frame("Stat Name" = c("Name", "Nation", "Matches", "Minutes", "Goals", "Assists", "Penatlies",
                                     "Yellow Cards", "Red Cards"),
                     "Player 1" = c(input$player1, input$cont1, mat_p1, min_p1, gapyr[1], gapyr[2], gapyr[3], gapyr[4], gapyr[5]),
                     "Player 2" = c(input$player2, input$cont2, mat_p2, min_p2, gapyr2[1], gapyr2[2], gapyr2[3], gapyr2[4], gapyr2[5]))
    colnames(dt) <- gsub("\\."," ",colnames(dt))
    dt
  })


  #Function which is used to return all the required Stats of a chosen club over the years.
  troph <- function(z, x){
    k <- numeric(6)
    k[2] = 20
    for(i in 1:24){
      y <- as.data.frame(x[[i]])
      if(z %in% y$Squad){
        if(y$Squad[1] == z){
          k[1] = k[1]+1
        }
        temp1 <- y$Rk[y$Squad == z]
        k[4] <- k[4] + y$W[y$Squad == z]
        k[5] <- k[5] + y$MP[y$Squad == z]
        if(temp1 < k[2]){
          k[2] = temp1
        }
        if(z %in% y$Squad[1:4]){
          k[3] = k[3] + 1
        }
        if(z %in% y$Squad[18:20]){
          k[6] = k[6] + 1
        }
      }
    } 
    return(k)
  }
  output$text <- renderText({
    input$team
  })

  #Shows the PL table of chosen year.
  output$tab2 <- renderTable({
    t <- as.data.frame(x[[2024-as.integer(input$year)]])
    head(t, n = 20)
  })

  #Shows the required Stats of a chosen club over the years.
  output$tab1 <- renderTable({
    k <- troph(input$team,x)
    t <- data.frame("Team" = input$team, "PL Titles" = k[1], "Best Finish" = k[2],
                    "UCL Finishes" = k[3], "Win%" = k[4]/k[5], "Relegations" = k[6])
    colnames(t) <- gsub("\\.", " ", colnames(t))
    colnames(t)[5] <- "Win %"
    t
  })

  #Shows the comparision of the required Stats of the chosen clubs over the years.
  output$tab3 <- renderTable({
    k <- troph(input$team1, x)
    t <- data.frame("Team" = input$team1, "PL Titles" = k[1], "Best Finish" = k[2],
                    "UCL Finishes" = k[3], "Win%" = k[4]/k[5], "Relegations" = k[6])
    colnames(t) <- gsub("\\.", " ", colnames(t))
    colnames(t)[5] <- "Win %"
    k <- troph(input$team2, x)
    u <- data.frame("Team" = input$team2, "PL Titles" = k[1], "Best Finish" = k[2],
                    "UCL Finishes" = k[3], "Win%" = k[4]/k[5], "Relegations" = k[6])
    colnames(u) <- gsub("\\.", " ", colnames(u))
    colnames(u)[5] <- "Win %"
    t <- rbind(t,u)
  })


  #Returns the plot of the chosen team and statistic.
  output$plot1 <- renderPlot({
    if(input$graph1 == "Wins"){
      k <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team %in% t$Squad){
          k[i] <- t$W[input$team == t$Squad]
        }
        else{
          k[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Wins",
           main = paste(input$team,"Wins",sep =" "),
           col = 'black',
           type = 'p',
           ylim = c(0,38),
           pch = 19
           )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team])
    }
    if(input$graph1 == "Losses"){
      k <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team %in% t$Squad){
          k[i] <- t$L[input$team == t$Squad]
        }
        else{
          k[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Losses",
           main = paste(input$team,"Losses",sep =" "),
           col = 'black',
           type = 'p',
           ylim= c(0,38),
           pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team])
    }
    if(input$graph1 == "Goal Difference"){
      k <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team %in% t$Squad){
          k[i] <- t$GD[input$team == t$Squad]
        }
        else{
          k[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Goal Difference",
           main = paste(input$team,"Goal Difference",sep =" "),
           col = 'black',
           type = 'p',
           pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team])
    }
    if(input$graph1 == "Position"){
      k <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team %in% t$Squad){
          k[i] <- t$Rk[input$team == t$Squad]
        }
        else{
          k[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Position",
           main = paste(input$team,"Position",sep =" "),
           col = 'black',
           type = 'p',
           ylim = c(1,20),
           pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team])
    }
    if(input$graph1 == "Points"){
      k <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team %in% t$Squad){
          k[i] <- t$Pts[input$team == t$Squad]
        }
        else{
          k[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Points",
           main = paste(input$team,"Points",sep =" "),
           col = 'black',
           type = 'p',
           pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team])
    }
  })
  output$text1 <- renderText({
    (paste(input$team1, "vs",input$team2,sep = " "))
  })


  #Returns the comparision plot of the chosen teams and statistic.
  output$plot2 <- renderPlot({
    if(input$graph2 == "Wins"){
      k <- numeric(24)
      l <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team1 %in% t$Squad){
          k[i] <- t$W[input$team1 == t$Squad]
        }
        else{
          k[i] <- NA
        }
        if(input$team2 %in% t$Squad){
          l[i] <- t$W[input$team2 == t$Squad]
        }
        else{
          l[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Wins",
           main = "Wins Comparision",
           col = 'black',
           type = 'p',
           ylim = c(0,38),
           pch = 19
      )
      points(x = c(2000:2023), y = l,
           col = 'green',
           type = 'p',
           ylim = c(0,38),
           pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team1])
      lines(x = c(2000:2023), y = l,col=team_colors[input$team2])
      legend("topright", legend=c(input$team1, input$team2),  
             fill = c("black","green"),box.lwd = 2, cex = 0.75)
    }
    if(input$graph2 == "Losses"){
      k <- numeric(24)
      l <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team1 %in% t$Squad){
          k[i] <- t$L[input$team1 == t$Squad]
        }
        else{
          k[i] <- NA
        }
        if(input$team2 %in% t$Squad){
          l[i] <- t$L[input$team2 == t$Squad]
        }
        else{
          l[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Losses",
           main = "Losses Comparision",
           col = 'black',
           type = 'p',
           ylim = c(0,38),
           pch = 19
      )
      points(x = c(2000:2023), y = l,
           col = 'green',
           type = 'p',
           ylim = c(0,38),
           pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team1])
      lines(x = c(2000:2023), y = l,col=team_colors[input$team2])
      legend("topright", legend=c(input$team1, input$team2),  
             fill = c("black","green"),box.lwd = 2, cex = 0.75)
    }
    if(input$graph2 == "Goal Difference"){
    k <- numeric(24)
    l <- numeric(24)
    for(i in 1:24){
      t <- as.data.frame(x[[25-i]])
      if(input$team1 %in% t$Squad){
        k[i] <- t$GD[input$team1 == t$Squad]
      }
      else{
        k[i] <- NA
      }
      if(input$team2 %in% t$Squad){
        l[i] <- t$GD[input$team2 == t$Squad]
      }
      else{
        l[i] <- NA
      }
    }
    plot(x = c(2000:2023), y = k,
         xlab = "Years",
         ylab = "Goal Difference",
         main = "Goal Difference Comparision",
         col = 'black',
         type = 'p',
         pch = 19
    )
    points(x = c(2000:2023), y = l,
           col = 'green',
           type = 'p',
           pch = 19
    )
    lines(x = c(2000:2023), y = k,col=team_colors[input$team1])
    lines(x = c(2000:2023), y = l,col=team_colors[input$team2])
    legend("topright", legend=c(input$team1, input$team2),  
           fill = c("black","green"),box.lwd = 2, cex = 0.75)
    }
    if(input$graph2 == "Position"){
      k <- numeric(24)
      l <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team1 %in% t$Squad){
          k[i] <- t$Rk[input$team1 == t$Squad]
        }
        else{
          k[i] <- NA
        }
        if(input$team2 %in% t$Squad){
          l[i] <- t$Rk[input$team2 == t$Squad]
        }
        else{
          l[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Position",
           main = "Position Comparision",
           col = 'black',
           type = 'p',
           ylim = c(1,20),
           pch = 19
      )
      points(x = c(2000:2023), y = l,
             col = 'green',
             type = 'p',
             ylim = c(1,20),
             pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team1])
      lines(x = c(2000:2023), y = l,col=team_colors[input$team2])
      legend("topright", legend=c(input$team1, input$team2),  
             fill = c("black","green"),box.lwd = 2, cex = 0.75)
    }
    if(input$graph2 == "Points"){
      k <- numeric(24)
      l <- numeric(24)
      for(i in 1:24){
        t <- as.data.frame(x[[25-i]])
        if(input$team1 %in% t$Squad){
          k[i] <- t$Pts[input$team1 == t$Squad]
        }
        else{
          k[i] <- NA
        }
        if(input$team2 %in% t$Squad){
          l[i] <- t$Pts[input$team2 == t$Squad]
        }
        else{
          l[i] <- NA
        }
      }
      plot(x = c(2000:2023), y = k,
           xlab = "Years",
           ylab = "Points",
           main = "Points Comparision",
           col = 'black',
           ylim = c(0,120),
           type = 'p',
           pch = 19
      )
      points(x = c(2000:2023), y = l,
             col = 'green',
             type = 'p',
             pch = 19
      )
      lines(x = c(2000:2023), y = k,col=team_colors[input$team1])
      lines(x = c(2000:2023), y = l,col=team_colors[input$team2])
      legend("topleft", legend=c(input$team1, input$team2),  
             fill = c("black","green"),box.lwd = 2, cex = 0.75)
    }
  })

  #Returns the Money spent vs Position finished for the selected Team.
  output$plot3 <- renderPlot({
    k <- numeric(24)
    l <- numeric(24)
    track <- 0
    for(i in 1:24){
      t <- as.data.frame(x[[25-i]])
      if(input$team %in% u[[2*i - 1]]){
        k[i] <- (u[[2*i]][input$team == u[[2*i-1]]])
        l[i] <- t$Rk[input$team == t$Squad]
        track <- track + 1
      }
      else{
        k[i] <- NA
        l[i] <- NA
      }
    }
    plot(k,l,
         xlab = "Net Spend(in ₹Cr)",
         ylab = "Finshing Position",
         main = paste(input$team,"Spend vs Finish Position",sep = " "),
         pch = 19,
         col = team_colors[input$team])
    if(track != 1){
      abline(lm(l~k))
    }
  })
  
  output$plotTest <- renderPlot({
    t <- as.data.frame(x[[2024-as.integer(input$year)]])
    i <- as.integer(input$year)-1999
    plot(u[[2*i]],t$Rk, pch = 19,
         xlab = "Money Spent",
         ylab = "Finish Position",
         main = paste("Money spent vs Finish Position in the year",input$year,sep=" "))
    abline(lm(t$Rk~(u[[2*i]])))
    correlation <- cor(u[[2*i]], t$Rk)
    text(x = min(u[[2*i]]), y = max(t$Rk), labels = paste("Correlation:", round(correlation, 2)), pos = 4, col = "black")
  })
}
shinyApp(ui = ui,server = server)
