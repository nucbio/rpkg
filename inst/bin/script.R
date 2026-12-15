#!/usr/bin/env Rscript

library(rpkg)

json <- commandArgs(trailingOnly = TRUE)[1]

args <- parse.json(json)

# Default parameters
defaults <- list(
  input = "input.txt",
  num = 1,
  output = "output.txt"
)

fun <- rpkg::mult

params <- get.args(fun, args, defaults)

do.call(fun, params)
