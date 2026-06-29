#  Load the Required Libraries
library(ranger)
library(caret)
library(data.table)
library(caTools)
library(pROC)
library(rpart)
library(rpart.plot)
library(neuralnet)
library(gbm)

setwd("D:/ALL asigments/DF/PROJECT03")

# Load the dataset
creditcard_data <- read.csv("creditcard.csv")

# Explore the Data
dim(creditcard_data)
head(creditcard_data, 6)
tail(creditcard_data, 6)

# Summary of the Data
table(creditcard_data$Class)
summary(creditcard_data$Amount)
names(creditcard_data)
var(creditcard_data$Amount)
sd(creditcard_data$Amount)

# Scale the Data to Remove Extreme Values
head(creditcard_data, 6)
creditcard_data$Amount <- scale(creditcard_data$Amount)

# Remove the 'Time' column
NewData <- creditcard_data[, -c(1)]
head(NewData)

# Split into Train and Test Sets (80/20)
set.seed(123)
data_sample <- sample.split(NewData$Class, SplitRatio = 0.80)
train_data  <- subset(NewData, data_sample == TRUE)
test_data   <- subset(NewData, data_sample == FALSE)
dim(train_data)
dim(test_data)

# Logistic Regression - Binomial

Logistic_Model <- glm(Class ~ ., train_data, family = binomial())
summary(Logistic_Model)
plot(Logistic_Model)

lr.predict <- predict(Logistic_Model, test_data, type = "response")  # FIXED
auc.gbm    <- roc(test_data$Class, lr.predict, plot = TRUE, col = "blue")

# Logistic Regression - Gaussian

Logistic_Model <- glm(Class ~ ., train_data, family = gaussian())
summary(Logistic_Model)
plot(Logistic_Model)

lr.predict <- predict(Logistic_Model, test_data, type = "response")  # FIXED
auc.gbm    <- roc(test_data$Class, lr.predict, plot = TRUE, col = "blue")


# Logistic Regression - Poisson

Logistic_Model <- glm(Class ~ ., train_data, family = poisson())
summary(Logistic_Model)
plot(Logistic_Model)

lr.predict <- predict(Logistic_Model, test_data, type = "response")  # FIXED
auc.gbm    <- roc(test_data$Class, lr.predict, plot = TRUE, col = "blue")

# Decision Tree
decisionTree_model <- rpart(Class ~ ., creditcard_data, method = 'class')
predicted_val      <- predict(decisionTree_model, creditcard_data, type = 'class')
probability        <- predict(decisionTree_model, creditcard_data, type = 'prob')
rpart.plot(decisionTree_model)


# ANN (Artificial Neural Network)

ANN_model <- neuralnet(Class ~ ., train_data, linear.output = FALSE)
plot(ANN_model)

predANN   <- compute(ANN_model, test_data)
resultANN <- predANN$net.result
resultANN <- ifelse(resultANN > 0.5, 1, 0)


# Gradient Boosting Model (GBM)
system.time({
  model_gbm <- gbm(
    Class ~ .,
    distribution      = "bernoulli",
    data              = rbind(train_data, test_data),
    n.trees           = 500,
    interaction.depth = 3,
    n.minobsinnode    = 100,
    shrinkage         = 0.01,
    bag.fraction      = 0.5,
    train.fraction    = nrow(train_data) / (nrow(train_data) + nrow(test_data))
  )
})

gbm.iter        <- gbm.perf(model_gbm, method = "test")
model.influence <- relative.influence(model_gbm, n.trees = gbm.iter, sort. = TRUE)
plot(model_gbm)