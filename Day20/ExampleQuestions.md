
### Q 

In a variable `dfs`, you have a list of data.frames, one for each location.


+ Check they have the same number of columns.

+ Determine what column names they have in common and which column names are only in some data.frames:




### Q

You have a data.frame with columns named `x` and `month`

+ In `x`, change the values -99 and -999 to `NA`

+ Multiply the values in `x` by 1.1 where `month` is December, January or February
  and x  is between 70 and 95 or x is between 30 and 40.




### Q
What is the following R code trying to accomplish? 

```{r}
for (i in (1:length(x)) ) {
    x[i] = x[i] + 2
}
```

+ What would happen if `x` was the empty vector - `numeric(0)`?

+ Rewrite it to take advantage of the vectorized nature of R.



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

+ Calculate how many rows correspond to the same date - day, month and year?
  What percent of the rows is this?

+ Create a new data.frame where we have a single row for each unique date
  and the entry is the "last" of the entries for that date.

+ Verify that the dates are unique, i.e., there is only one row for each observed date.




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



### Q 

Consider a text file 
```
   Jan, Feb, Mar, Apr, May, Jun, Jul, Aug, Sep, Oct, Nov, Dec
P1,  20,  10, 22, ...
P2,  22,    , 24, ...
P3,  17,   7, 17, ...
...
```
The values are temperatures. The values P1, P2, P3 correspond to different locations.

+ Read this into a data.frame with 3 columns - month, location (P1, P2, P3, ...) and the corresponding values.

+ How would you verify the results are correct?




