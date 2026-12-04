# STA141A Fall 2026 
## Professor Duncan Temple Lang


This is the repository for Duncan Temple Lang's Fall 2026 STA141A  course.

+ Day 1
   + [Slides/](Day1/Day1.html)
   + [data](Data/SFHouses.rds)
   + [R session](Day1/Rsession), [R commands](Day1/Rcode.R), [R commands markdown](Day1/Rcode.md)

   + readRDS()
   + ls() - list the variables in your workspace/global environment
   + class() & typeof()
   + nrow(), ncol(), dim() - number of rows and columns of a data.frame.
   + $ (e.g. d$date) to access an individual column/element in a list/data.frame
   + format() - converting a Date to a different format - and many other types of data
   + table() - frequence table/counts of the different possible values

+ [Day2](Day2)
   + [Summary of Topics](Day2/README.md)
   + [R session](Day2/Rsession), [R commands](Day2/Rcode.R), [R commands markdown](Day2/Rcode.md)
   + [Useful functions](Day2/UsefulFunctions.md)
   + [Rmarkdown example](Day2/eg.Rmd)
       + create PDF - `rmarkdown::render("eg.Rmd", "pdf_document")`
	   + extract all R code - `knitr::purl("eg.Rmd", documentation = 0)`

+ [Day3](Day3)
   + [README](Day3/README.md)
      + [Outliers](Day3/outliers.md)
      + [NA and is.na()](Day3/is.na.Rmd)	  
      + [Univariate](Day3/univariate.md)
  	  + [matplot](Day3/matplot.md)
      + [Graphical/plot guidelines](Day3/Plots.md)
 	  + [Report guidelines](Day3/Report.md)

   + [R session](Day3/Rsession), [R commands](Day3/Rsession.R), [R commands markdown](Day3/Rsession.md)


+ Day4
   + Combining data from 2 or more vectors or data.frames
   + match()
   + merge()
   + No laptop
   + Chalk & board discussion on 


+ [Day5](Day5)
   + How R finds variables
      + search() 
	  + ls()
   + Basics of function calls
      + lazy evaluation of arguments
   + Matching values in 2 vectors/data.frames
      + subsetting by name in a vector and rownames in a data.frame
      + match()
   + [R session](Day5/Rsession), [R commands](Day5/Rcode.R), [R commands markdown](Day5/Rcode.md)


+ [Day6](Day6)
     + [R session](Day6/Rsession), [R commands](Day6/Rcode.R), [R commands markdown](Day6/Rcode.md)
	 + [Outline](Day6/Outline.md) 	 
     + [merge.md](Day6/merge.md) 	 

+ [Day7](Day7)
	+ [slides](Day7/slides.html)
	    + subsetting
		+ match()
		+ merge
    + [merge.md](Day6/merge.md)
	    + example
		   + match() and merge()
	    + identical()
		+ all.equal()
    + [R session](Day7/Rsession), [R commands](Day7/Rcode.R), [R commands markdown](Day7/Rcode.md)


+ [Day 8](Day8)
    + Read the individual political contribution data from the FEC
	   + Example data [Data/itcont_small.txt](Data/itcont_small.txt)
	+ Start reading the NASA data, e.g. [Data/NASA/temperature1.txt](Data/NASA/temperature1.txt)
    + [R session](Day8/Rsession), [R commands](Day8/Rcode.R), [R commands markdown](Day8/Rcode.md)


+ [Day 9](Day9)
	+ [topics, strategy, steps](Day9/Outline.md)
	    + writing functions 
   	    + browser() and debugging.
    + [nasa functions](Day9/nasa.R)
    + [R session](Day9/Rsession), [R commands](Day9/Rcode.R), [R commands markdown](Day9/Rcode.md)



+ [Day 10](Day10)
   + Reading data - strategies and implementation.
   + Writing functions
   + Debugging code
   + [README](Day10/Plan.md)
   + Finish NASA data
      + read many files
	  + get an error
	    + try()
      + warnings		
         + add `na.strings = "...."`
   + [update read() function](Day10/NASA/nasa2.R) for na.strings
   + [R session for NASA](Day10/NASA/NASARsession),
     [R session for NASA R](Day10/NASA/NASARsession.R), [R session for NASA markdown](Day10/NASA/NASARsession.md)
   + NCBI Data
      + [NCBI Iteratons](NCBI/README.md)
   + [R session](Day10/Rsession), [R commands](Day10/Rcode.R), [R commands markdown](Day10/Rcode.md)

+ [Day 11](Day11)
   + Review session
   + [Functions Used in class & homeworks](FunctionsUsed.md)
   + [Topics](Topics.md)
   + [R session](Day11/Rsession), [R commands](Day11/Rcode.R), [R commands markdown](Day11/Rcode.md)
   + Finding non-local variables in your functions
   ```{r}
   codetools::findGlobals(myFun, FALSE)$variables
   ```
   
+ [Day 12](Day12)
   + Mid-term exam.
   + Bring a blue book and pen/pencil.




+ [Day 13](Day13)
    + Reading the [NCBI data](Data/NCBIQuery.txt) using functions
    + [topLevel.R](Day10/NCBI/topLevel.R)
        + to create the blocks of text
    + [Day10 function files README](Day10/NCBI/README.md)
   + [R session](Day13/Rsession), [R commands](Day13/Rcode.R), [R commands markdown](Day13/Rcode.md)
   + [Topics for day 13](Day13/Outline.md)


+ [Day 14](Day14)
    + [R session](Day14/Rsession), [R commands](Day14/Rcode.R), [R commands markdown](Day14/Rcode.md)  
    + [Outline](Day14/plan.md)
    + Finish examing the NCBI functions and their evolution.
      + debugging
  
+ [Day 15](Day15)
    + Vectorized functions
      + integrate example
      + combining 2 columns of word, ordering each pair.
          + [README](Day15/README_2words.md)
          + [sim.R](Day15/sim.R)
          + [sample words](Day15/2colWords.rds)
      + .nknots.smspl in smooth.spline - Not covered in class.
        + [original](Day14/nknots.smspl.R)
        + [vectorized](Day14/nknots.smspl_2.R)
      + [Messy Dates](Day14/readDates.R)  - Covered in Discussion Section
        + [data](Data/messyDates.txt)

+ [Day 16](Day16)
    + [Outline](Day16/plan.md)
        + Outline of bootstrap
    + [Bootstrap code](Day16/bootstrap.R)
    + [sample data - RDS file](Day16/x.rds)

+ [Day 17](Day17)
    + [Weighted averages](Day17/weights.R)
    + [Weighted least squares](Day17/weightedLS.R)


+ [Day 18](Day18)
    + k-Nearest Neighbors
    + Cross-validation  
    + [Outline](Day18/plan.md)
    + [1-D classification example - run R code](Day18/1d.R)
    + [1-D notes](Day18/1d.md)
    + [2-D classification example - run R code](Day18/knnCircle.R)      
    + [Cross Validation](Day18/CrossValidation.md)
    + [R session](Day18/Rsession), [R commands](Day18/Rcode.R), [R commands markdown](Day18/Rcode.md)  


+ [Day 19](Day19)
    + [Manual k-nearest neighbors computations](Day19/knn.R)
    + [Questions for completing k-NN](Day19/Questions.md)
    + [Functions used](Day19/FunsUsed)      

+ [Day 20](Day20)
    + [Topics for Exam & Review](Day20/Review.md)
    + [Sample Questions](Day20/ExampleQuestions.md)
    + [Sample Questions & Answers](Day20/Examples.md)      
        + [amount.rds](Day20/amount.rds)  (and [mkData.R](Day20/mkData.R) to create the data)
