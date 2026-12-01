

# Questions


##  b) How do we get V = 10 non-overlapping test sets


Note that once we have the indices for a test set, the corresponding training set is 
all of the other/remaining observations.


## a) Compute predictions for k = 1, 2, 3, ...


## c) Different distance metric

```{r}
Dm = as.matrix(dist(data, method = 'manhattan'))
```

Now can repeat the computations we did for the original distance matrix:

+ V = 10 test sets
+ nearest neighbor predictions for k
+ For k = 1, 2, ....  
+ Predictions for each k for each test observation
+ Compare prediction and actual test observation value
+ Compute overall % correct for each k

+ Get best k and metric in terms of overall % correct.

