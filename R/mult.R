#' Multiply numbers from a file
#'
#' Reads numbers from a text file, multiplies each value by \code{num}, and
#' writes the results to an output text file.
#'
#' @param input Path to the input text file containing one number per line.
#' @param num Number to multiply each value by.
#' @param output Path to the output text file.
#'
#' @return Invisibly returns the vector of multiplied values.
#' @export
#'
#' @examples
#' \dontrun{
#' mult("input.txt", 2, "output.txt")
#' }
mult <- function(input, num, output) {
  if (!file.exists(input)) {
    stop("Input file does not exist.")
  }

  vals <- as.numeric(readLines(input))
  if (any(is.na(vals))) {
    stop("Input file contains non-numeric values.")
  }

  result <- vals * num
  writeLines(as.character(result), output)
  invisible(result)
}
