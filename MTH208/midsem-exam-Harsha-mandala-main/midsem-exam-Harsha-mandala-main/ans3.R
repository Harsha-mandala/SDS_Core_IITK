## paste all your code here for Problem 3 of the exam
library(rvest)
library(tidyverse)
library(dplyr)

html1 = read_html("https://www.scimagojr.com/journalrank.php?area=2600&category=2613")
table1 = html_table(html1)[[1]]

html2 = read_html("https://www.scimagojr.com/journalrank.php?category=2613&area=2600&page=2&total_size=268")
table2 = html_table(html2)[[1]]

html3 = read_html("https://www.scimagojr.com/journalrank.php?category=2613&area=2600&page=3&total_size=268")
table3 = html_table(html3)[[1]]

html4 = read_html("https://www.scimagojr.com/journalrank.php?category=2613&area=2600&page=4&total_size=268")
table4 = html_table(html4)[[1]]

html5 = read_html("https://www.scimagojr.com/journalrank.php?category=2613&area=2600&page=5&total_size=268")
table5 = html_table(html5)[[1]]

html6 = read_html("https://www.scimagojr.com/journalrank.php?category=2613&area=2600&page=6&total_size=268")
table6 = html_table(html6)[[1]]

type = c(table1$Type , table2$Type , table3$Type , table4$Type , table5$Type , table6$Type)
SJR = c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
Titlec(table1$Title , table2$Title , table3$Title , table4$Title , table5$Title , table6$Title)
`H index`c(table1$`H index` , table2$`H index` , table3$`H index` , table4$`H index` , table5$`H index` , table6$`H index`)
`Total Docs. (2023)`c(table1$`Total Docs. (2023)` , table2$`Total Docs. (2023)` , table3$`Total Docs. (2023)` , table4$`Total Docs. (2023)` , table5$`Total Docs. (2023)` , table6$`Total Docs. (2023)`)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
c(table1$SJR , table2$SJR , table3$SJR , table4$SJR , table5$SJR , table6$SJR)
