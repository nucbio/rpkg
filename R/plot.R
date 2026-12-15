#' Plot numbers from a file
#'
#' Reads numbers from a text file and draws a minimalistic bar plot with one
#' bar per value.
#'
#' @param input Path to the input text file containing one number per line.
#'
#' @return Invisibly returns the ggplot object.
#' @import ggplot2
#' @export
#'
#' @examples
#' \dontrun{
#' plot("input.txt")
#' }
plot <- function(input) {
  if (!file.exists(input)) {
    stop("Input file does not exist.")
  }

  vals <- as.numeric(readLines(input))
  if (any(is.na(vals))) {
    stop("Input file contains non-numeric values.")
  }

  df <- data.frame(index = seq_along(vals), value = vals)

  p <- ggplot2::ggplot(df, ggplot2::aes(x = factor(index), y = value)) +
    ggplot2::geom_bar(stat = "identity", fill = "steelblue") +
    ggplot2::theme_minimal() +
    ggplot2::labs(x = "Index", y = "Value", title = "Bar Plot from File")

  print(p)
  invisible(p)
}
