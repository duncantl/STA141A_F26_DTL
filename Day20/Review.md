
## Preparation Materials

+ Read the sample solutions for the
    + mid-term
    + homeworks

+ Git repository
    + Computational strategies for solving problems.
    + R sessions
  


## Topics

+ Fundamentals
   + Subsetting
      + logical condition     
      + position
      + negative position
      + name
   + table()
   + tapply()/group by 

+ Exploring and summarizing data and objects
   + class(), typeof()
   + names()
   + dim(), ncol(), nrow()
   + summary()
   + table()     
   + Graphical displays - plot(), boxplot(), ...

+ Logical conditions
   + is.na()
   + & versus &&, | verus ||
   
+ Transforming data
   + combining into data.frame
   + creating new variables.

+ Wide and Long form.
   + Convert between the two formats.

+ cbind/rbind
   + do.call()

+ Reading data
   + read.csv(), read.table()
      + skip
   + strsplit()

+ Grouping lines by start/end of sections
    + `split(ll, cusum(condition))`

+ merge()/match()
   + combining observations from 2 or more data.frames/vectors
  
+ Categorical variables
    + factor(), ordered()
    + cut()  
    + when to use, e.g.
     + ordered 
      + months to preserve the order, not alphabetically as character vector
      + grades  A+, A, A-, B+, ...
      + Freshman, Sophmore, Junior, Senior, Super-Senior
    + factor
      + digits 0, 1, 2, ..., 9 in k-nn
          + not treating them as numbers we can add/subtract/...
            + categories

+ Writing functions
   +
```r
fun = 
function(param1, param2)
{
   code
}
```
   + return value
   + verifying/testing functions are correct.

+ Debugging
   + functions - browser(), debug()
   + when and how to use
     + strategies  
     + if(condition) browser()

+ Vectorization
   + calling vectorized functions (with vectors, not scalars)
   + via operating on subsets
   + grouping operations
       + e.g., call to rnorm() for each group rather than separate call for each observation.

+ Sampling
    + sample()
    + rnorm(), rexp(), ..
    + mixture model - i.e., 2 step sampling but vectorized.

+ Bootstrap
   + generate new values for, e.g., Y*, X*, epsilon* and `Y* = Beta X* + epsilon*`
   + rnorm(), rexp() and `r*` functions to generate random numbers from a given distribution.
     
+ Cross-validation
   + know when to use it
   + be able to sketch the code for doing cross-validation
   + understand how to subset the distance matrix for test and training
     
