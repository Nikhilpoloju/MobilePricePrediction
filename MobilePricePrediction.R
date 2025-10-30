library(ggplot2)
library(caret)
library(e1071)
library(class)
library(rpart)
library(rpart.plot)
library(ggcorrplot)


df <- read.csv("C:/Users/nikhi/Downloads/archive (1)/train.csv")
head(df)
cat("Dataset Dimensions:", dim(df), "\n")
cat("Missing values per column:\n")
print(colSums(is.na(df)))
df <- df[!duplicated(df), ]
df$price_range <- as.factor(df$price_range)
str(df)
summary(df)

ggplot(df, aes(x = price_range, fill = price_range)) +
  geom_bar() +
  ggtitle("Distribution of Mobile Price Range") +
  theme_minimal()
corr <- round(cor(df[ , sapply(df, is.numeric)]), 2)
ggcorrplot(corr, lab = TRUE, hc.order = TRUE, type = "lower")

#example of correlation b/w RAM and Price Range
ggplot(df, aes(x = ram, y = price_range, color = price_range)) +
  geom_point(alpha = 0.6) +
  ggtitle("RAM vs Price Range") +
  theme_minimal()

X <- df[, -which(names(df) == "price_range")]
y <- df$price_range
X_scaled <- as.data.frame(scale(X))
data_scaled <- cbind(X_scaled, price_range = y)

df$price_range <- as.factor(df$price_range)
sum(is.na(df))

set.seed(42)
trainIndex <- createDataPartition(data_scaled$price_range, p = 0.75, list = FALSE)
trainData <- data_scaled[trainIndex, ]
testData <- data_scaled[-trainIndex, ]



#K-Nearest Neighbors (KNN)
set.seed(42)
knn_model <- knn(train = trainData[, -ncol(trainData)],
                 test = testData[, -ncol(testData)],
                 cl = trainData$price_range,
                 k = 5)
knn_acc <- mean(knn_model == testData$price_range)
cat("\n🔹 KNN Accuracy:", round(knn_acc, 4), "\n")
print(confusionMatrix(knn_model, testData$price_range))


#Naive Bayes
nb_model <- naiveBayes(price_range ~ ., data = trainData)
nb_pred <- predict(nb_model, newdata = testData)
nb_acc <- mean(nb_pred == testData$price_range)
cat("\n🔹 Naive Bayes Accuracy:", round(nb_acc, 4), "\n")
print(confusionMatrix(nb_pred, testData$price_range))


#Decision Tree
dt_model <- rpart(price_range ~ ., data = trainData, method = "class", cp = 0.01)
rpart.plot(dt_model, main = "Decision Tree for Mobile Price Prediction")
dt_pred <- predict(dt_model, newdata = testData, type = "class")
dt_acc <- mean(dt_pred == testData$price_range)
cat("\n🔹 Decision Tree Accuracy:", round(dt_acc, 4), "\n")
print(confusionMatrix(dt_pred, testData$price_range))


#comparision
results <- data.frame(
  Model = c("KNN", "Naive Bayes", "Decision Tree"),
  Accuracy = c(knn_acc, nb_acc, dt_acc)
)

ggplot(results, aes(x = Model, y = Accuracy, fill = Model)) +
  geom_bar(stat = "identity") +
  ylim(0, 1) +
  theme_minimal() +
  ggtitle("Model Accuracy Comparison")

best_model <- results[which.max(results$Accuracy), ]
cat("\n Best Performing Model:", best_model$Model, "with accuracy", round(best_model$Accuracy, 4), "\n")


#Example of predicting mobile price range with Naive Bayes
new_mobile <- data.frame(
  battery_power = 2500,
  blue = 1,
  clock_speed = 1.5,
  dual_sim = 1,
  fc = 12,
  four_g = 1,
  int_memory = 32,
  m_dep = 0.5,
  mobile_wt = 150,
  n_cores = 4,
  pc = 13,
  px_height = 800,
  px_width = 1200,
  ram = 3000,
  sc_h = 12,
  sc_w = 6,
  talk_time = 12,
  three_g = 1,
  touch_screen = 1,
  wifi = 1
)
prediction <- predict(nb_model, newdata = new_mobile)
print(prediction)

