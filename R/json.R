#' Parse a JSON arguments file
#'
#' Reads a JSON file and returns its contents as a list of arguments.
#'
#' @param json Path to the JSON file containing arguments.
#'
#' @return A list of parsed arguments.
#' @importFrom jsonlite fromJSON
#' @export
#'
#' @examples
#' \dontrun{
#' parse.json("args.json")
#' }
parse.json <- function(json) {
  if (is.na(json)) {
    stop("Please provide a JSON arguments file.")
  }

  if (!file.exists(json)) {
    stop("Arguments file does not exist.")
  }

  args <- jsonlite::fromJSON(json)
  return(args)
}


#' Merge arguments with defaults and validate required parameters
#'
#' Fills missing arguments from \code{defaults} and checks that every required
#' formal argument of \code{fun} is available in \code{args}.
#'
#' @param fun Function whose formal arguments define the required parameters.
#' @param args List of arguments provided by the user.
#' @param defaults Named list of default argument values.
#'
#' @return A list containing all arguments for \code{fun}.
#' @export
#'
#' @examples
#' \dontrun{
#' defaults <- list(input = "input.txt", num = 1, output = "output.txt")
#' get.args(mult, list(num = 2), defaults)
#' }
get.args <- function(fun, args, defaults) {

  # Merge defaults with provided args
  for (name in names(defaults)) {
    if (!name %in% names(args)) {
      args[[name]] <- defaults[[name]]
    }
  }

  # Check that all required parameters are present
  required <- names(formals(fun))

  missing <- setdiff(required, names(args))
  if (length(missing) > 0) {
    stop(paste("Missing required arguments:", paste(missing, collapse = ", ")))
  }
  return(args)
}
