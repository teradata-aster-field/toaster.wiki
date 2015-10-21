#
#                 How R programmers evolve:
#
#     phase 1              phase 2             phase 3
#     -------              -------             -------
#  I didn't know   -->  I forgot about -->   Why is there 
#  this function!       this function!     no such function?!
# 
#
# Resources:
# Project Home Page: 
#   https://bitbucket.org/grigory/toaster
# CRAN page: 
#   http://cran.r-project.org/web/packages/toaster/index.html
# Aster wiki page (in process of moving over to bitbucket but is contains more materials so far):
#   https://confluence.asterdata.com/pages/viewpage.action?pageId=24846919
# --------------------------------------


require(toaster)
require(ggplot2)
require(RColorBrewer)
require(scales)

close(conn)
conn = odbcDriverConnect(connection="driver={Aster ODBC Driver};server=141.206.75.100;port=2406;database=partners2013;uid=beehive;pwd=beehive")
conn = odbcDriverConnect(connection="driver={Aster ODBC Driver};server=10.25.98.12;port=2406;database=beehive;uid=db_superuser;pwd=asterDBA")

# table summary
pitchingInfo = getTableSummary(conn, 'pitching_enh')

battingInfo = getTableSummary(conn, 'batting_enh', where='yearid between 2000 and 2013')

teamsInfo = getTableSummary(conn, tableName='teams_enh', where='yearid between 1960 and 2013')

viewTableSummary(pitchingInfo)


# 1. showData
# 1.1. boxplot format
# 1.1.1. Batting stats with coordinate flip
showData(channel=NULL, tableName='batting_enh', tableInfo=battingInfo, format='boxplot', 
         include = c('ab','tb','tob','so','h','bb','g_batting','g'),
         coordFlip=TRUE,
         defaultTheme=theme_grey())

# 1.1.2. Pitching stats with facets: free_x makes single boxplot per facet
showData(channel=NULL, tableName='pitching_enh', tableInfo=pitchingInfo, format='boxplot',
         include=c('bfp','er','h','ipouts','r','so'), 
         facet=TRUE, scale="free_x", ncol=3)

# 1.1.3. Pitching stats with facets: free make each facet scale differently,
#        useIQR=TRUE makes boxes larger as plots extend only within IQR range.
showData(channel=NULL, tableName='pitching_enh', tableInfo=pitchingInfo, format='boxplot',
         include=c('bfp','er','h','ipouts','r','so'), useIQR=TRUE,
         facet=TRUE, scale="free", ncol=3)

# 1.2. histogram format
# 1.2.1. Pitching stats in 2000s, number of bins 50
showData(conn, 'pitching_enh', tableInfo=pitchingInfo,
         include=c('baopp', 'era', 'whip', 'ktobb', 'fip'), 
         format='histogram', numBins=50, 
         where='yearid between 2000 and 2013')

# 1.2.3. Pitching stats in 2000s and ab>= 30, number of bins 100 
showData(conn, 'batting_enh', battingInfo,
         include=c('ba','ta','slg'),
         format='histogram', numBins=100, facet=TRUE,
         where='yearid between 2000 and 2013 and ab >= 30')

# 1.3. correlation (corr) format
# 1.3.1. Correlation of pitching stats
showData(conn, tableName='pitching_enh', tableInfo=pitchingInfo, 
         include=c('w', 'l', 'g', 'ipouts', 'h', 'er', 'hr', 'bb', 'so', 'bfp', 'r'),
         format='corr', corrLabel='value', digits=2, shapeSizeRange=c(5,25), 
         defaultTheme=theme_classic(base_size=12))

# 1.4. scatterplot format
# 1.4.1. Pitching stats scatterplots SO and ER for 10,000 sample size,
#        with facet wrap by leagues (AL, NL)
showData(conn, 'pitching_enh', format='scatterplot', 
         include=c('so', 'er'), # facetName="lgid", pointColour="lgid", 
         sampleSize=10000, regressionLine=TRUE,
         title="SO vs ER by League 1980-2000", 
         where='yearid between 1980 and 2000')

# 1.4.2. Pitching stats scatterplot SO and ER for 1% sample size,
#        with facet grid of leagues and decades
showData(conn, 'pitching_enh', format='scatterplot', 
         include=c('so','er'), facetName=c('lgid','decadeid'), pointColour="lgid",
         sampleFraction=0.1, regressionLine=TRUE,
         title="SO vs ER by League by Decade 1980 - 2012",
         where='yearid between 1980 and 2012')


# 2. Percentiles and Boxplots
# 2.1. Single boxplot
allBAPerc = computePercentiles(conn, "batting_enh", columns="ba")
createBoxplot(allBAPerc, fill=NULL, title="BA Boxplot", useIQR=TRUE)


# 2.2. Boxplots of multiple columns with facet grid by leagues and decades
teamsAllBatting = computePercentiles(conn, "baseball.batting_enh", columns = c("ba", "slg", "ta"),
                                     by=c('lgid','decadeid'), where="yearid >= 1980")
createBoxplot(teamsAllBatting, x='column', facet=c('lgid', 'decadeid'), useIQR=TRUE, coordFlip=TRUE, 
              title="Batting by Leagues and Decades",
              legendPosition="none")

sqlQuery(conn, "SELECT * FROM baseball.batting_enh LIMIT 100")


# 3. Histograms 
# 3.1. Compare pitching ERA of Texas and NY Yankees in 2000s
h2000s = computeHistogram(conn, 'pitching_enh', 'era',
                          binsize=0.2, startvalue=0, endvalue=10, by='teamid',
                          where="yearID between 2000 and 2012 and teamid in ('NYA','TEX')")
createHistogram(h2000s, fill='teamid', facet='teamid', title='TEX vs. NYY 2000-2012', xlab='ERA', ylab='count',
                legendPosition='none')


# 3.2. Compare batting BA by leagues and decades between 1960 and 2009
hBADecadeLg=computeHistogram(conn, 'batting_enh', 'ba', by=c('lgid','decadeid'),
                             startvalue=0.01, endvalue=0.5, binsize=0.01,
                             where="decadeid between 1960 and 2000")
createHistogram(hBADecadeLg, fill='lgid', facet=c('decadeid','lgid'), facetScales='fixed', 
                title='AL vs. NL Batting Avg 1960-2009', xlab='BA', ylab='count',
                breaks=seq(from=0.0, to=0.5, by=0.05), paletteValues = c("red","blue"),
                legendPosition='none')


# 4. Population Pyramid
# 4.1. Batting BA by Leagues
battingHist = computeHistogram(conn, tableName='batting_enh', columnName='ba', 
                               binsize=.01, startvalue=0.01, endvalue=0.51,
                               by='lgid', where='yearid between 2000 and 2013')
createPopPyramid(data=battingHist, divideBy='lgid', values=c('NL','AL'),
                 title="Batting BA Pyramid by MLB Leages", xlab='BA', ylab='Player Count')


# 5. Bar charts
# 5.1. Simple bar chart of average ERA by team
bc = computeBarchart(channel=conn, tableName="(select * from pitching_enh) t ", category="teamid",
                     aggregates="AVG(era) era", 
                     where="yearid >= 2000 and lgid='AL'")
createHistogram(bc, "teamid", "era", fill="teamid", 
                title = "AL Teams Average ERA in 2000s", legendPosition="none")

# 5.2. Average Franchise wins-loss difference trend by decades
franchwl = computeBarchart(conn, "teams_enh", "franchid",
                           aggregates=c("AVG(w) w", "AVG(l) l", "AVG(w-l) wl"),
                           by="decadeid",
                           where="yearid >=1960 and lgid = 'AL'")
createHistogram(franchwl, "decadeid", "wl", fill="franchid",
                facet="franchid", ncol=5, facetScales="fixed",
                legendPosition="none",
                trend=TRUE,
                title="Average W-L difference by decade per team (AL)",
                ylab="Average W-L")

# 5.3. Top 30 KtoBB players since 1960 with IPouts Color Gradient scaled bars
playerTopKtoBB = computeBarchart(conn, "pitching_enh", "playerid",
                                 aggregates=c("AVG(ktobb) ktobb", "AVG(ipouts) ipouts"),
                                 where="lgid in ('AL','NL') and yearid > 1960",
                                 top=30, orderBy="ktobb desc")
createHistogram(playerTopKtoBB, "playerid", "ktobb", fill="ipouts",
                scaleGradient=scale_fill_gradient("IP Outs", high="red4", low="tan"))



# 6. Correlation Matrices
# 6.1. Pitching Metrics correlation Matrix
cormat = computeCorrelations(channel=conn, "pitching_enh", pitchingInfo, 
                             include = c('w','l','cg','sho','sv','ipouts','h','er','hr','bb','so','baopp',
                                         'era','whip','ktobb','fip'),
                             where = "decadeid = 2000", test=FALSE)
# removed dups
cormat = cormat[cormat$metric1 < cormat$metric2, ]
# format numbers
cormat$value = round(cormat$value, 2)
createBubblechart(cormat, "metric1", "metric2", "value", fill="sign", legendPosition="none")

# 7. Bubble Chart
# 7.1. Bubble Chart of Teams with facet grid of leagues and decades
bubble = computeHeatmap(conn, 'teams_enh', 'franchid', 'decadeid',
                        aggregates=c("SUM(BA*AB)/SUM(AB) ba", 
                                     "SUM(IPOuts*ERA)/SUM(IPOuts) era",
                                     "ROUND(AVG(8-rank)) rank",
                                     "MIN(lgid) lgid"),
                        where="yearid between 1970 and 2009")
createBubblechart(bubble, "ba", "era", "rank", label="franchid", fill="franchid",
                  facet=c("decadeid","lgid"), #ncol=1, 
                  scaleSize = FALSE, shapeSizeRange=c(1,15), shapeMaxSize = 15,
                  title="Team Ranks by BA and ERA", 
                  labelSize = 5, labelColour = "black", labelVJust = 1,
                  themeExtra = guides(fill = guide_legend("Teams", ncol=2), size = guide_legend("Rank")))

# 8. Heatmaps
# 8.1. Heatmap of Average Win-Loss Diffeference by Decade with 
#      diverging color gradients
hmFranchWinLoss = computeHeatmap(conn, "teams_enh", 'franchid', 'decadeid', 'avg(w-l) wl', 
                                 where="decadeid >= 1950", test=FALSE)
createHeatmap(hmFranchWinLoss, 'decadeid', 'franchid', 'wl', 
              divergingColourGradient = TRUE,
              title = "Average Franchise Win-Loss by Decade")

# 8.2. Team ERAs Yearly (1990-2012) with facet wrap by Leagues
pitchERA = computeHeatmap(conn, 'pitching_enh', 'teamid', 'yearid',
                          aggregates=c("SUM(IPOuts*ERA)/SUM(IPOuts) era"),
                          where="yearid between 1990 and 2012", by="lgid")
!createHeatmap(pitchERA, 'yearid', 'teamid', 'era',
              title='ERA Heatmap AL vs. NL 1990-2012', xlab='Year', ylab='Team',
              lowGradient="red", highGradient=muted("grey", l=30, c=250),
              text=TRUE, percent=FALSE, digits=3,
              facet='lgid', legendPosition="none")


# 9. Linear Regression
# 9.1. Simple model with 3 numerical predictors:
#      BA predcited with RBI, BB, SO
model12 = computeLm(channel=conn, tableName="batting_enh", formula= ba ~ rbi + bb + so)
summary(model12)
plot(model12)

# 9.2. Added ER predictor to the model and on subset of the table
modelNL = computeLm(channel=conn, tableName="pitching_enh", formula= era ~ er + hr + bb + so, 
                    where = "yearid >= 2000 and lgid = 'NL'")
summary(modelNL)
plot(modelNL)

# 9.3. Added categorical predictor by league
modelLg = computeLm(channel=conn, tableName="batting_enh", formula=ba ~ rbi + bb + so + lgid, 
                    where="lgid in ('AL','NL')")
summary(modelLg)
plot(modelLg)


# 9.4. Category predictor with more than 2 values, also lowered sample size to 500 rows 
#      (coefficients are always computed on all data in the table)
modelTeam10K = computeLm(channel=conn, tableName="batting_enh", formula=ba ~ rbi + bb + so + teamid,
                         sampleSize = 50, where="teamid in ('TEX','NYY','OAK','PIT','DET') and yearid >= 1990")
coefficients(modelTeam10K)
summary(modelTeam10K)


# 10. Dual Parallel Execution

# 10.1 Table Summary
system.time(
  battingInfo_mpp <- getTableSummary(channel=conn, 'batting',
                                 include=c('r', 'h', 'g', 'hr', 'bb', 'so', 'x2b', 'x3b', 'lgid', 'playerid', 'yearid', 'teamid'),
                                 #include=c('r', 'h', 'g'),
                                 mode=TRUE)
)

library(doParallel)

cl = makeCluster(6)
registerDoParallel(cl, cores=6)
system.time(
  battingInfo_mpppar <- getTableSummary(channel=conn, 'batting',
                                    include=c('r', 'h', 'g', 'hr', 'bb', 'so', 'x2b', 'x3b','lgid', 'playerid', 'yearid', 'teamid'),
                                    mode=TRUE, parallel=TRUE)
)
stopCluster(cl)

# 10.2 
dsn = "PresalesPartnersDB"
close(conn)
conn = odbcConnect(dsn)
system.time(
  allBattingPerc <- computePercentiles(conn, "batting_enh", columns=c("ba","g","r","h","x2b","x3b","hr","bb","so",
                                                                      "ab","rbi","sb","cs","ibb","hbp","sh","sf"),
                                       parallel=FALSE)
)

system.time(
  allBattingPerc <- computePercentiles(conn, "batting_enh", columns=c("ba","g","r","h","x2b","x3b","hr","bb","so",
                                                                      "ab","rbi","sb","cs","ibb","hbp","sh","sf"),
                                       parallel=TRUE)
)


# 11. Text Parsing and TF / TF-IDF
savedDir = getwd()
setwd("..\\Blogs\\R")
source('opendallasutil.R')


# BEFORE MOVING FORWARD DO THIS:
# create directory wordclouds in the current directory
# if it already exists silently ignore warning
dir.create(file.path(getwd(), 'wordclouds'), showWarnings = FALSE)

# Compute TF by day part 

# 11.1 1-grams
daypart_tf_1gram = computeTf(conn, "public.dallaspoliceall", docId="extract('hour' from offensestarttime)::int/6",  
                             textColumns=c('offensedescription','offensenarrative'),
                             parser=nGram(1, punctuation="[-\\\\\\[.,?#%\\!:;~()&@`=/''<>\\\\d\\\\|\\\\+\\\\*\\\\$\\\\\\]]+",
                                          delimiter='[  \\t\\b\\f\\r:\"]+'),
                             stopwords=c(stopwords,
                                         'ELEMENTS','END','COMP','LISTED','SUSP','STATED','DATE','TIME',
                                         'PROPERTY','LOCATION','TOOK'))

# clouds
createDallasWordcloud(daypart_tf_1gram, 'tf', 0, n=1, maxWords=200)
createDallasWordcloud(daypart_tf_1gram, 'tf', 1, n=1, maxWords=200)
createDallasWordcloud(daypart_tf_1gram, 'tf', 2, n=1, maxWords=200)
createDallasWordcloud(daypart_tf_1gram, 'tf', 3, n=1, maxWords=200)

# comparsion cloud
createComparisoncloud(daypart_tf_1gram, c('0','1','2','3'), 'tf_1gram_daypart')

# 11.2 1-grams tf log
daypart_tf_log_1gram = computeTf(conn, "public.dallaspoliceall", docId="extract('hour' from offensestarttime)::int/6",  
                                 textColumns=c('offensedescription','offensenarrative'),
                                 parser=nGram(1, punctuation="[-\\\\\\[.,?#%\\!:;~()&@`=/''<>\\\\d\\\\|\\\\+\\\\*\\\\$\\\\\\]]+",
                                              delimiter='[  \\t\\b\\f\\r:\"]+'),
                                 weighting="log", stopwords=stopwords)

# comparsion cloud
createComparisoncloud(daypart_tf_log_1gram, c('0','1','2','3'), 'tf_log_1gram_daypart', size=3000)

# 11.3 2-grams
daypart_tf_2gram = computeTf(conn, "public.dallaspoliceall", docId="extract('hour' from offensestarttime)::int/6",  
                             textColumns=c('offensedescription','offensenarrative'),
                             parser=nGram(2, punctuation="[-\\\\\\[.,?#%\\!:;~()&@`=/''<>\\\\d\\\\|\\\\+\\\\*\\\\$\\\\\\]]+",
                                          delimiter='[  \\t\\b\\f\\r:\"]+'),
                             stopwords=stopwords)

createDallasWordcloud(daypart_tf_2gram, 'tf', 0, n=2, maxWords=200)
createDallasWordcloud(daypart_tf_2gram, 'tf', 1, n=2, maxWords=200)
createDallasWordcloud(daypart_tf_2gram, 'tf', 2, n=2, maxWords=200)
createDallasWordcloud(daypart_tf_2gram, 'tf', 3, n=2, maxWords=200)

# comparsion cloud
createComparisoncloud(daypart_tf_2gram, c('0','1','2','3'), 'tf_2gram_daypart', size=1200)

# 11.4 log tf
daypart_tf_log_2gram = computeTf(conn, "public.dallaspoliceall", docId="extract('hour' from offensestarttime)::int/6",  
                                 textColumns=c('offensedescription','offensenarrative'),
                                 weighting="log",
                                 parser=nGram(2, punctuation="[-\\\\\\[.,?#%\\!:;~()&@`=/''<>\\\\d\\\\|\\\\+\\\\*\\\\$\\\\\\]]+",
                                              delimiter='[  \\t\\b\\f\\r:\"]+'),
                                 stopwords=stopwords)

# comparsion cloud
createComparisoncloud(daypart_tf_log_2gram, c('0','1','2','3'), 'tf_log_2gram_daypart', size=1000)


# 11.5 2-grams tf-idf
daypart_tfidf_2gram = computeTfIdf(conn, "public.dallaspoliceall", docId="extract('hour' from offensestarttime)::int/6",  
                                   textColumns=c('offensedescription','offensenarrative'),
                                   parser=nGram(2, punctuation="[-\\\\\\[.,?#%\\!:;~()&@`=/''<>\\\\d\\\\|\\\\+\\\\*\\\\$\\\\\\]]+",
                                                delimiter='[  \\t\\b\\f\\r:\"]+'),
                                   stopwords=stopwords)

createDallasWordcloud(daypart_tfidf_2gram, 'tf_idf', 0, n=2, maxWords=200, size=1300)
createDallasWordcloud(daypart_tfidf_2gram, 'tf_idf', 1, n=2, maxWords=200, size=1300)
createDallasWordcloud(daypart_tfidf_2gram, 'tf_idf', 2, n=2, maxWords=200, size=1300)
createDallasWordcloud(daypart_tfidf_2gram, 'tf_idf', 3, n=2, maxWords=200, size=1300)

# comparsion cloud
createComparisoncloud(daypart_tfidf_2gram, c('0','1','2','3'), 'tfidf_2gram_daypart', maxWords=250, size=1600)

# restore project working directory
setwd(savedDir)



