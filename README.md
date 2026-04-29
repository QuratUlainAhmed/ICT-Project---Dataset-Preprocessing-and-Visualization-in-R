# ICT-Project---Dataset-Preprocessing-and-Visualization-in-R
Made by Qurat Ulain (me, hehe) as part of my Information and Technology (ICT) Course.

The dataset used in this analysis is the Titanic dataset, obtained from   Kaggle: https://www.kaggle.com/datasets/brendan45774/test-file?resource=download  T
he dataset contains information about passengers who were aboard the Titanic, with the  goal of predicting whether a passenger survived or did not survive the disaster. 

REPORT:
1.1. Target Variable (Survived) 
o 1 = Survived    
o 0 = Did not survive 
1.2 
Features  
o Numerical: Age, Fare, SibSp, Parch 
o Categorical: Sex, Pclass, Embarked 
2. Key Findings 
2.1. Summary Statistics of Numerical Features 
o Passenger ages range from babies to old people 
o Fare values vary a lot, with most passengers paying lower fares. 
o Most passengers traveled alone or with a small family according to low values of SibSp 
and Parch. 
2.2. Distribution of Categorical and Numerical Features 
o The dataset contains more male passengers than female passengers. 
o Survival was not evenly distributed; more passengers did not survive than survived. 
o Passengers in higher classes (1st class) had a higher survival rate compared to those in 
lower classes. 
2.3. Insights from Visualizations and Correlation Matrix 
o The correlation matrix indicates weak to moderate relationships between numerical 
features. 
o Fare shows some correlation with passenger class, suggesting wealthier passengers were 
more likely to be in higher classes. 
o Boxplots comparing Age and Survival show that survivors tended to be younger on 
average 
3. Data Cleaning 
o Missing values in the Age and Fare column were replaced using the median and mean 
values 
o Categorical variables were converted into factors so that R correctly treats them as 
categories during analysis and visualization

Also explored many visualizations including Bar Graphs, Histograms, Boxplots, Scatter Plots, Correlation Matrix
