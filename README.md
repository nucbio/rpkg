# rpkg

A minimal R package to multiply numbers from a file and plot them.

## Installation

### From directory
```bash
R CMD INSTALL rpkg
```

### From GitHub
```r
install.packages("pak")
pak::pkg_install("nucbio/rpkg")
```

## Usage

### 1. Direct usage (without JSON)
In R:
```r
library(rpkg)
mult(input = "input.txt", num = 2, output = "output.txt")
```

### 2. Usage with JSON file
Create an `args.json` file:
```json
{
  "input": "input.txt",
  "num": 2,
  "output": "output.txt"
}
```

Run from terminal:
```bash
Rscript inst/bin/script.R args.json
```

### 3. Plotting
To plot the contents of a text file:
```r
library(rpkg)
plot("input.txt")
```

![Plot example](docs/barplot.webp)
