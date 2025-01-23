# https://developers.google.com/optimization/pack/knapsack
# This version is better than Knapsack Problem V2


library(lpSolveAPI)


#### Input Variables ####

PROBLEM_TYPES <- c("integer", "binary", "real")

values_3 <- c(360, 83, 59, 130, 431, 67, 230, 52, 93, 125, 670, 892, 600, 38, 48, 147,
              78, 256, 63, 17, 120, 164, 432, 35, 92, 110, 22, 42, 50, 323, 514, 28,
              87, 73, 78, 15, 26, 78, 210, 36, 85, 189, 274, 43, 33, 10, 19, 389, 276,
              312)
weights_3 <- c(7, 0, 30, 22, 80, 94, 11, 81, 70, 64, 59, 18, 0, 36, 3, 8, 15, 42, 9, 0,
               42, 47, 52, 32, 26, 48, 55, 6, 29, 84, 2, 4, 18, 56, 7, 29, 93, 44, 71,
               3, 86, 66, 31, 65, 0, 79, 20, 65, 52, 13)

capacity_3 <- 850
opt_type_3 <- "max"
direction_3 <- "<="

problem_type_3 <- PROBLEM_TYPES[2]


#### Setup the Problem ####

item_count_3 <- length(values_3)
weight_count_3 <- length(weights_3)
stopifnot(item_count_3 == weight_count_3)

lp_model_3 <- make.lp(0, item_count_3)

set.objfn(lp_model_3, values_3)
add.constraint(lp_model_3, weights_3, direction_3, capacity_3)

lp.control(lp_model_3, sense = opt_type_3)
set.type(lp_model_3, 1:item_count_3, problem_type_3)


#### Run the Problem ####

solve(lp_model_3)
key_3 <- get.variables(lp_model_3)
get.objective(lp_model_3)
get.constr.value(lp_model_3)
# get.total.iter(lp_model_3)
# get.solutioncount(lp_model_3)

packed_items_3 <- values_3[key_3 == 1]
packed_weights_3 <- weights_3[key_3 == 1]

print(key_3)

cat(packed_items_3, sep = ", ")
cat(packed_weights_3, sep = ", ")
