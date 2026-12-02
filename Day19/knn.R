source("../Day18/knnCircle.R")
with(train, plot(x, y, col = rep(colors, N), pch = type))

# Consider the dataset train
data = train
dim(data)
nrow(data)

# Suppose we only have x, y and type
data = train[, c("x", "y", "type")]

data$type = factor(data$type)
summary(data)


# Compute distance matrix

D = as.matrix(dist(data[, c("x", "y")], method = "euclidean"))
summary(as.numeric(D))


set.seed(19456)
# Consider one test set. 10% of total data
idx = sample(nrow(data), 35)

# Check no repeats/duplicates
any(duplicated(idx))

testLabels = data$type[idx]
trainingLabels = data$type[ - idx ]

summary(data$type)
summary(testLabels)
summary(trainingLabels)

plot(data$x, data$y, type = "n")
points(data[-idx, "x"], data[-idx, "y"], col = "blue", pch = as.character(data$type[ - idx ]))
points(data[idx, "x"], data[idx, "y"], col = "orange", pch = as.character(data$type[ idx ]))


Dt = D[idx, - idx ]


length(testLabels)
length(trainingLabels)


# For each observation in the test set,
# find the nearest neighbors

abline(v = data$x[ idx ][1], col = "grey")
abline(h = data$y[ idx ][1], col = "grey")


ord = apply(Dt, 1, order)

dim(ord)

# Let's transpose this.

ord = t(ord)

# For k = 5, find the k nearset neighbors in the training data and the corresponding types 

k = 5
tri = ord[1, 1:k]
tri

# These are indices/observation numbers in the training set,
# *NOT* data.
# Need to ensure we map to the corresponding observation for type.

# Can look in trainingLabels
# Same as d$type[ - idx]



# The first k  nearest neighbors for test observation 1

ti = ord[1, 1:k]
ti

# Check the distances
Dt[1, ti]

kl = trainingLabels[ti]
kl
tt = table(kl)
tt
which.max(tt)
names(tt)[which.max(tt)]

testLabels[1]

# So no matches!

# What about k = 10

ti2 = ord[1, 1:10]
trainingLabels[ti2]

####
knnTypes = 
function(idx, k, trainingTypes)
{
    trainingTypes[ idx[ 1: k ]  ]
}

knnTypes(ord[1,], 5, trainingLabels)

knnTypes(ord[1,], 10, trainingLabels)



p = t( apply(ord, 1, knnTypes, 5, trainingLabels) )
dim(p)
head(p)

pt = t( apply(ord, 1, function(x) table(knnTypes(x, 5, trainingLabels) )))
head(pt)

nt = apply(pt, 1, function(x) sum(x == max(x)))
# No ties

predict = colnames(pt)[apply(pt, 1, which.max)]
actual = testLabels


table(predict, actual)

# Confusion matrix
# count of what we predicted versus what it actually was for each possible type

# Not necessarily symmetric.
# Predicted * for 2 test observations that were #
# But for actual *, had 3 predictions that were #.
# Recall how many of each we started with and were in the test and training data.frames.



# k = 10
k = 10
pt.10 = t( apply(ord, 1, function(x) table(knnTypes(x, k, trainingLabels) )))
nt.10 = apply(pt.10, 1, function(x) sum(x == max(x)))
# 1 tie


predict.10 = colnames(pt.10)[apply(pt.10, 1, which.max)]


# To examine the actual nearest neighbor values for the ties
knn.10 = t( apply(ord, 1, function(x) knnTypes(x, k, trainingLabels) ))

knn.10[ which(nt.10 > 1) , , drop = FALSE]
pt.10[ nt.10 > 1,]

# How might we handle/resolve the tie?

# Need to do this programmatically to handle any tie.

# Can't use the testLabel.


df.10 = data.frame(predict = predict.10, actual = testLabels, tie = nt.10 > 1)
df.10$k = 10
df.10$distance = "euclidean"

df.10[df.10$tie, ]

df.10[df.10$tie, "predict"] = "#"

# So actually getting it wrong. But that was the rule we came up with for a tie.

table(df.10$predict, df.10$actual)

table(df.10$predict == df.10$actual)



# Same for k = 5

df.5 = data.frame(predict = predict, actual = testLabels, tie = nt > 1)
df.5$k = 5
df.5$distance = "euclidean"

df.k = rbind(df.5, df.10)

o = tapply(df.k, df.k$k, function(x) table(x$predict == x$actual))
o2 = do.call(rbind, o)

o2[,2]/rowSums(o2)


# This is for 2 possible values of k
# What about k = 1, 2, 3, 4, 6, 7, 8, 9, 11, ....

# Only one test set.

##########

# Do this for
#  a)  different possible values of k = 1, 2, 3, ...., 315
#  b)  different non-overlapping test sets - break into V = 10 separate test sets
#  c)  different measure of distance, e.g., manhattan




#########################
#
# Alternative to indexing into trainingLabels,
# we could also put the row numbers from d as column names on order and/or Dt
# and use these as identifiers/names for subsetting.

colnames(Dt) = (1:nrow(data))[ -idx]
# Also put the identifiers on the rows of Dt to map to rows in D.
rownames(Dt) = idx

# Check the two sets of identifiers have nothing in common as we expect.
length(intersect(rownames(Dt), colnames(Dt)))


# Recompute ord or put the column and row names on again
ord = t(apply(Dt, 1, order))

colnames(ord) = colnames(Dt)

# Check again.
length(intersect(rownames(ord), colnames(ord)))
