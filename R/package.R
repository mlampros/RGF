#-------------------------
# Load the python-modules
#-------------------------


RGF_mod <- NULL; RGF_utils <- NULL; SCP <- NULL;


.onLoad <- function(libname, pkgname) {

  # the python packages that 'reticulate' installs in a temporary environment, if the user has not selected a python configuration
  reticulate::py_require(c("rgf_python", "scikit-learn", "scipy", "numpy"))

  # delay load the modules ( python is not started when the package is loaded, but the first time that a module is accessed via $ )
  RGF_mod <<- reticulate::import("rgf.sklearn", delay_load = TRUE)

  RGF_utils <<- reticulate::import("rgf.utils", delay_load = TRUE)

  SCP <<- reticulate::import("scipy", delay_load = TRUE, convert = FALSE)

  # stop the worker processes of the 'joblib' python package at the end of the R session ( see the 'stop_python_workers' function )
  reg.finalizer(parent.env(environment()), function(e) stop_python_workers(), onexit = TRUE)
}


# The estimators use the 'joblib' python package if the 'n_jobs' parameter is not equal to 1. The worker processes that
# 'joblib' starts are not stopped when the R session ends: they stay alive for up to 5 minutes (a command that waits for
# the output of the R session, for instance a pipe in a terminal, waits as long) and python prints warnings about leaked
# 'semlock' objects. This function stops these worker processes. It does nothing if python was not started, or if 'joblib'
# did not start worker processes

stop_python_workers <- function() {

  try({

    if (reticulate::py_available(initialize = FALSE)) {

      module_name <- "joblib.externals.loky.reusable_executor"

      loaded_modules <- reticulate::import("sys", convert = FALSE)$modules

      if (reticulate::py_to_r(loaded_modules$`__contains__`(module_name))) {

        executor <- reticulate::py_get_attr(reticulate::import(module_name), "_executor", silent = TRUE)

        if (!is.null(executor) && !inherits(executor, "python.builtin.NoneType")) {

          if (reticulate::py_has_attr(executor, "terminate")) {
            executor$terminate(kill_workers = TRUE)                    # the 'joblib' executor: stops the workers and removes the temporary folders
          }
          else {
            executor$shutdown(wait = TRUE, kill_workers = TRUE)
          }
        }
      }
    }
  }, silent = TRUE)

  invisible(NULL)
}
