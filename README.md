
[![R-CMD-check](https://github.com/mlampros/RGF/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/mlampros/RGF/actions/workflows/R-CMD-check.yaml)
[![CRAN_Status_Badge](https://www.r-pkg.org/badges/version/RGF)](https://CRAN.R-project.org/package=RGF)
[![Downloads](https://cranlogs.r-pkg.org/badges/grand-total/RGF?color=blue)](https://www.r-pkg.org/pkg/RGF)


## RGF (Regularized Greedy Forest)
<br>

The **RGF** package is a wrapper of the [Regularized Greedy Forest (RGF)](https://github.com/RGF-team/rgf) *python* package, which also includes a [Multi-core implementation (FastRGF)](https://github.com/RGF-team/rgf/tree/master/FastRGF). More details on the functionality of the RGF package can be found in the [blog-post](https://mlampros.github.io/2018/02/14/the_RGF_package/), in the [package vignette](https://mlampros.github.io/RGF/articles/the_RGF_package.html) and in the package Documentation.

<br>

**UPDATE 01-01-2027**: The R package is developed again in this repository (*mlampros/RGF*). Between 17-08-2018 and the end of 2026 it was part of the [official RGF repository](https://github.com/RGF-team/rgf/tree/master/R-package), which holds the *RGF*, *FastRGF* and *rgf_python* source code and the versions of the R package up to 1.0.9. Issues of the R package should be reported [here](https://github.com/mlampros/RGF/issues).

<br>

**References:**

[Rie Johnson and Tong Zhang, Learning Nonlinear Functions Using Regularized Greedy Forest](https://arxiv.org/abs/1109.0887)

[RGF](https://github.com/RGF-team/rgf/tree/master/RGF)

[FastRGF](https://github.com/RGF-team/rgf/tree/master/FastRGF)

[python-package](https://github.com/RGF-team/rgf/tree/master/python-package)


<br>

### **System Requirements**

<br>

* Python (>= 3.7)

* the [rgf_python](https://pypi.org/project/rgf-python/), *scikit-learn*, *scipy* and *numpy* Python packages

<br>

All of them are **installed automatically**: if no Python configuration is selected, the [reticulate](https://github.com/rstudio/reticulate) R package (>= 1.41.0) creates a temporary Python environment with these packages the first time that a function of *RGF* uses Python (an internet connection is required the first time).

<br>

The *rgf_python* package (version 3.12.0) includes the executable files of *RGF* and *FastRGF* for **Linux (x86_64)**, **Windows (64-bit, x86_64)** and **macOS with an Intel processor** (the macOS files were built with g++-11 and need its runtime libraries). For any other system, for instance a Mac with an Apple Silicon processor or an ARM version of Linux or Windows, *rgf_python* is built from source when it is installed. This requires a C++ compiler and *cmake*, and *FastRGF* is built only if the installer finds g++ version 5 to 11, see the [installation instructions of the python-package](https://github.com/RGF-team/rgf/tree/master/python-package#installation).

<br>

To use your own Python configuration, install the Python packages in it,

<br>

```R

reticulate::virtualenv_create("r-rgf", packages = c("rgf_python", "scikit-learn", "scipy", "numpy"))

```

<br>

and select it **before** the first use of an *RGF* function in a new R session,

<br>

```R

reticulate::use_virtualenv("r-rgf", required = TRUE)

# or, for any other Python installation
# reticulate::use_python("/path/to/python", required = TRUE)

library(RGF)

# the Python configuration and the modules that are used
reticulate::py_config()

```

<br>

The following lines show if the executable files of *RGF* and *FastRGF* can be used in the selected Python configuration,

<br>

```R

config = reticulate::import("rgf.utils")$Config()

config$RGF_AVAILABLE

config$FASTRGF_AVAILABLE

```

<br>

### **Installation of the RGF package**

<br>

To install the package from CRAN use, 

<br>

```R

install.packages('RGF')


```
<br>

and to download the latest version from GitHub use the *install_github* function of the *remotes* package,
<br><br>

```R

remotes::install_github('mlampros/RGF')

```
<br>
Use the following link to report bugs/issues,
<br><br>

[https://github.com/mlampros/RGF/issues](https://github.com/mlampros/RGF/issues)
<br>

### **Citation:**

If you use the code of this repository in your paper or research please cite both **RGF** and the **original articles / software**:

* [https://CRAN.R-project.org/package=RGF/citation.html](https://CRAN.R-project.org/package=RGF/citation.html)

<br>
