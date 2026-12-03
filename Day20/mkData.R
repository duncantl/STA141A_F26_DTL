
set.seed(13642)
N = 60
d = seq(as.Date('2025/9/1'), as.Date('2026/12/15'))
d2 = sample(d, N)
d2[sample(1:N, 10)] = sample(d2, 10, replace = TRUE)
table(d2)

df = data.frame(
    day = format(d2, "%d"),
    month = format(d2, "%B"),
    year = format(d2, "%Y"),    
    amount = rnorm(N, 500, 200),
    category = sample(c("Computing", "Subscriptions", "Travel"), N, replace = TRUE)
)


saveRDS(df, "amounts.rds")
