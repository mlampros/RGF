
#.......................................
# skip a test if python is not available      [ see: https://github.com/rstudio/reticulate/tree/master/tests/testthat ]
#.......................................

skip_test_if_no_python <- function() {

  testthat::skip_on_cran()             # the first use of Python can download Python and its modules

  if (!isTRUE(try(reticulate::py_available(initialize = TRUE), silent = TRUE)))
    testthat::skip("Python bindings not available for testing")
}


#.........................................
# skip a test if a module is not available      [ see: https://github.com/rstudio/reticulate ]
#.........................................

skip_test_if_no_module <- function(MODULE) {    # MODULE is of type character string ( length(MODULE) >= 1 )

  module_exists <- FALSE

  try({
    if (length(MODULE) == 1) {
      module_exists <- reticulate::py_module_available(MODULE)}
    else {
      module_exists <- sum(as.vector(sapply(MODULE, function(x) reticulate::py_module_available(x)))) == length(MODULE)
    }
  }, silent = TRUE)

  if (!module_exists) {
    testthat::skip(paste0(paste(MODULE, collapse = ", "), " is not available for testthat-testing"))
  }
}


#.........................................................................
# TRUE if the python object is a scipy sparse matrix of the given format
# ( 'csr_matrix' or 'csc_matrix' ). The name of the module of these classes
# is not the same in all scipy versions, for instance 'scipy.sparse.csr.csr_matrix'
# became 'scipy.sparse._csr.csr_matrix'
#.........................................................................

is_scipy_sparse <- function(py_obj, format) {

  any(grepl(paste0("^scipy[.]sparse[.].*", format, "$"), class(py_obj)))
}


#...........................................................................
# skip a test if the executable files of the 'rgf_python' package cannot be
# used ( 'RGF' or 'FastRGF' ). They come with the 'rgf_python' package, but
# not for all operating systems and processors: for instance 'rgf_python'
# has to be built from source on an ARM processor, and 'FastRGF' is built
# only if a suitable compiler is available
#...........................................................................

skip_test_if_no_executable <- function(ALGORITHM) {    # ALGORITHM is a character vector with the values 'RGF' and / or 'FastRGF'

  for (item in ALGORITHM) {

    available <- tryCatch({

      config <- reticulate::import("rgf.utils")$Config()

      isTRUE(if (item == "RGF") config$RGF_AVAILABLE else config$FASTRGF_AVAILABLE)

    }, error = function(e) FALSE)

    if (!available) {
      testthat::skip(paste0("the executable files of ", item, " are not available in the 'rgf_python' package"))
    }
  }
}
