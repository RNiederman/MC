# https://en.wikipedia.org/wiki/Knapsack_problem


library(lpSolveAPI)


#### Input Variables ####

OPT_TYPES <- c("max", "min")
PROBLEM_TYPES <- c("integer", "binary", "real")
DIRECTIONS <- c("<=", "=", ">=")


colors_4 <- c("green", "gray", "red", "blue", "yellow")

values_4 <-  c( 4, 2, 1, 2, 10)
weights_4 <- c(12, 1, 1, 2,  4)

capacity_4 <- 15

opt_type_4 <- OPT_TYPES[1]
direction_4 <- DIRECTIONS[1]
problem_type_4 <- PROBLEM_TYPES[1]


#### Setup the Problem ####

item_count_4 <- length(values_4)
weight_count_4 <- length(weights_4)
stopifnot(item_count_4 == weight_count_4)

lp_model_4 <- make.lp(0, item_count_4)

set.objfn(lp_model_4, values_4)
add.constraint(lp_model_4, weights_4, direction_4, capacity_4)

lp.control(lp_model_4, sense = opt_type_4)
set.type(lp_model_4, 1:item_count_4, problem_type_4)


#### Run the Problem ####

solve(lp_model_4)
key_4 <- get.variables(lp_model_4)
get.objective(lp_model_4)
get.constr.value(lp_model_4)
# get.total.iter(lp_model_4)
# get.solutioncount(lp_model_4)

key_4

# if any number of each book is available -> 3x yellow books + 3x gray books
# if only one of each book is available -> all except for the green book