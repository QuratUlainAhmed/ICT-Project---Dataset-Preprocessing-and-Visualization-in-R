rm(list=ls())  
gc()  

# this is only for meeeee
#setwd("D:/sem3/ICT Project - Titanic")
getwd()

titanic <- read.csv("titanic.csv")
dir()

str(titanic)

colSums(is.na(titanic))

titanic$Age[is.na(titanic$Age)] <- median(titanic$Age, na.rm = TRUE)
titanic$Fare[is.na(titanic$Fare)] <- mean(titanic$Fare, na.rm = TRUE)

titanic <- titanic[!duplicated(titanic), ]

titanic$Survived <- factor(titanic$Survived)
titanic$Sex <- factor(titanic$Sex)
titanic$Pclass <- factor(titanic$Pclass)
titanic$Embarked <- factor(titanic$Embarked)

summary(titanic[, c("Age", "Fare", "Ticket")])

library(ggplot2)

ggplot(titanic, aes(x = Survived)) +
  geom_bar(fill = "pink") +
  labs(title = "Survival Count", x = "Survived", y = "Count")

# 3.3

ggplot(titanic, aes(x = Age)) +
  geom_histogram(binwidth = 5, fill = "skyblue", color = "black") +
  labs(title = "Age Distribution")

ggplot(titanic, aes(y = Fare)) +
  geom_boxplot(fill = "lightgreen") +
  labs(title = "Fare Distribution")

ggplot(titanic, aes(x = Sex)) +
  geom_bar(fill = "lightblue") +
  labs(title = "Passenger Gender Distribution")

# 3

install.packages("corrplot")
library(corrplot)

num_data <- titanic[, c("Age", "Fare", "SibSp", "Parch")]
cor_matrix <- cor(num_data)
# correlation matrix here !!!!!!!!!!!!!!!!11
corrplot(cor_matrix, method = "color", type = "upper")

# scatter plot
ggplot(titanic, aes(x = Age, y = Fare)) +
  geom_point(alpha = 0.5) +
  labs(title = "Age vs Fare")

# boxplot
ggplot(titanic, aes(x = Survived, y = Age)) +
  geom_boxplot(fill = "lightgreen") +
  labs(title = "Age vs Survival")
# shows that younger passengers had higher survival rates

titanic_scaled <- titanic
titanic_scaled[, c("Age", "Fare")] <- scale(titanic_scaled[, c("Age", "Fare")])

titanic$FamilySize <- titanic$SibSp + titanic$Parch + 1
# family size may influence survival probability

# testing training
set.seed(123)
index <- sample(1:nrow(titanic), 0.8 * nrow(titanic))
train_data <- titanic[index, ]
test_data <- titanic[-index, ]
