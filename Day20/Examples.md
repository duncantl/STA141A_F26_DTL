### Q 

In a variable `dfs`, you have a list of data.frames, one for each location.


+ Check they have the same number of columns.

+ Determine what column names they have in common and which column names are only in some data.frames:


#### Answer

```{r}
all(sapply(dfs, ncol) == ncol(dfs[[1]]))
```
Or
```{r}
length(unique(sapply(dfs, ncol))) == 1
```


```{r}
vars = lapply(dfs, names)
tt = table(unlist(v))
names(tt)[ tt == length(dfs) ]

names(tt)[ tt != length(dfs) ]

split(names(tt),  tt == length(dfs)) 
```


### Q

You have a data.frame with columns named `x` and `month`

+ In `x`, change the values -99 and -999 to `NA`

+ Multiply the values in `x` by 1.1 where `month` is December, January or February
  and x  is between 70 and 95 or x is between 30 and 40.


#### Answer

```{r}
df$x [ !is.na(df$x) & df$x %in% c(-99, -999) ] = NA
```

Or
```{r}
df$x [ !is.na(df$x) & (df$x == -99 | -999) ] = NA
```


```{r}
w = !is.na(df$x) & ( (df$x >= 70 & df$x < 95) | (df$x >= 30 & df$x <= 40) )
w2 = !is.na(df$month) & df$month %in% c("December", "January", "February")
w3 = w & w2
df$x[w3] =  df$x[w3] * 1.1
```



### Q
What is the following R code trying to accomplish? 

```{r}
for (i in (1:length(x)) ) {
    x[i] = x[i] + 2
}
```

+ What would happen if `x` was the empty vector - `numeric(0)`?

+ Rewrite it to take advantage of the vectorized nature of R.

#### Answer

+ It is attempting to add 2 to each element of x.

+ Starting with the empty numeric vector, the result et x equals the vector with a single value which is
  `NA`, i.e., `c(NA)`.

+ Vectorizing
```{r}
x = x + 2
```



### Q
What is the following R code trying to accomplish? Rewrite it to take advantage of the
vectorized nature of R.
```{r}
n = length(x)
for (i in 1:n) {
   if (x[i] < -1 )
     y[i] = 0
   else {
     if (x[i] > 1)
       y[i] = 1
     else
       y[i] = 3*x^2
   }
}
```


#### Answer

```{r}
w = x < -1
y[w] = 0
w = x > 1
y[w] = 1
w = x >= -1 & x <= 1
y[w] = 3*x[w]^2
```

If you use ifelse(), it is doing the calculations for every element of 3 times
which is unnecessary.

### Q

Suppose we have a data.frame `df` where the first 6 rows are
```
  day    month year   amount      category
1  01 February 2026 403.2012 Subscriptions
2  12  October 2025 624.6463     Computing
3  03  October 2026 311.7973        Travel
4  29    April 2026 476.7062 Subscriptions
5  21 February 2026 255.6781     Computing
6  15 November 2025 348.3034        Travel
```

(Sample data is in `amounts.rds`.)

+ Calculate how many rows correspond to the same date - day, month and year?
  What percent of the rows is this?

+ Create a new data.frame where we have a single row for each unique date
  and the entry is the "last" of the entries for that date.

+ Verify that the dates are unique, i.e., there is only one row for each observed date.


#### Answer

```{r}
dmy = paste(df$day, df$month, df$year, sep = ",")
dmy[duplicated(dmy)]
tt = table(dmy)
tt[tt > 1]
sum(tt[tt > 1])
sum(tt[tt > 1])/nrow(df)

g = split(df, list(df$day, df$month, df$year))
w = sapply(g, nrow) > 1
table(w)
sum(sapply(g[w], nrow))
```

```{r}
g2 = lapply(g, function(x) x[nrow(x), ])
df2 = do.call(rbind, g2)
```



```{r}
dmy2 = paste(df2$day, df2$month, df2$year, sep = ",")
all(table(dmy2) == 1)
```

### Q

Consider the following R code
```{r}
othF =
function( v = 3) 
  v * x


myF =
function(x = 5)
{
 z = 2
 anF = function()  x * z 

 anF()
}
```

```{r}
x = 11
y = 7
v = 2
```

What is the return value from the following function calls. It is possible that the call will result in
an error. If so, write ERROR and say what type of error you expect.

+ othF(y)
+ myF()
+ myF(y)
+ othF()
+ othF(z)    
+ myF(othF())
+ othF(myF())
+ othF(x)
+ othF(myF(), 10)

#### Answer

+ othF(y)
    + 77
+ myF()
    + 10
+ myF(y)
    + 14
+ othF()
    + 33
+ othF(z)
    + ERROR - no variable named z
+ myF(othF())
    + 66
+ othF(myF())
    + 110
+ othF(x)
    + 121
+ othF(myF(), 10)
    + ERROR



### Q 

Consider a text file 
```
   Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec
P1  20,  10, 22, ...
P2  22,    , 24, ...
P3  17,   7, 17, ...
...
```
The values are temperatures. The values P1, P2, P3 correspond to different locations.

+ Read this into a data.frame with 3 columns - month, location (P1, P2, P3, ...) and the corresponding values.

+ How would you verify the results are correct?


#### Answer

We want a data.frame with 3 columns

+ month
+ location
+ value


```{r}
d0 = read.csv("file.csv")
```
This makes the location the row.names of the data.frame since
there is one more column than there are elements of the first line
which is the header/column names.

```{r}
d = data.frame(value = unlist(d0),
               month = rep(names(d0), each = nrow(d0)),
               location = rep(rownames(d0), ncol(d0)))
```

Count the number of values for each value of month

```{r}
table(d$month)
table(d$location)
table(d$location, d$month)

table(is.na(d$value))
table(is.na(unlist(d0)))
```

```
d$month = ordered(d$month, c("Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"))
plot(d$month, d$value)
```
  
