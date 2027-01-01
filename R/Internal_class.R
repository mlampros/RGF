#' Internal R6 class for all secondary functions used in RGF and FastRGF
#'
#' @importFrom R6 R6Class
#' @keywords internal
# A data.frame is converted to a matrix. The 'reticulate' package converts a data.frame to a python object that the
# estimators can use only if the 'pandas' python package is installed, otherwise the estimators give an error

df_2matrix <- function(x) {

    if (is.data.frame(x)) {
        x <- as.matrix(x)
    }

    return(x)
}


Internal_class <- R6::R6Class(
    "Internal_class",
    lock_objects = FALSE,
    public = list(

        # 'fit' function
        #----------------
        fit = function(x, y, sample_weight = NULL) {
            private$rgf_init$fit(df_2matrix(x), y, sample_weight)
            return(invisible(NULL))
        },

        # 'predict' function
        #--------------------
        predict = function(x) {
            return(private$rgf_init$predict(df_2matrix(x)))
        },

        # 'predict' function [ probabilities ]
        #--------------------
        predict_proba = function(x) {
            return(private$rgf_init$predict_proba(df_2matrix(x)))
        },

        # 'cleanup' function
        #-------------------
        cleanup = function() {
            private$rgf_init$cleanup()
            return(invisible(NULL))
        },

        # 'get_params' function
        #----------------------
        get_params = function(deep = TRUE) {
            return(private$rgf_init$get_params(deep))
        },

        # score function
        #---------------
        score = function(x, y, sample_weight = NULL) {
            return(private$rgf_init$score(df_2matrix(x), y, sample_weight))
        },

        # feature importance
        #-------------------
        feature_importances = function() {
            return(private$rgf_init$feature_importances_)
        },

        # dump-model
        #-----------
        dump_model = function() {
            return(private$rgf_init$dump_model)
        },
        
        # save_model
        #-----------
        save_model = function(filename) {
          private$rgf_init$save_model(filename)
          return(invisible(NULL))
        }
    ),

    private = list(
        rgf_init = NULL
    )
)
