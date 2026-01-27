#' aal3 atlas
#'
#' Anatomical parcellation based on the last version of the Automated Anatomical Labeling (AAL3). 
#' See \url{https://www.gin.cnrs.fr/fr/outils/aal/}.
#'  
#' An automated anatomical parcellation of the spatially normalized single-subject 
#' high-resolution T1 volume provided by the Montreal Neurological Institute (MNI) 
#' with an alternative parcellation of the orbitofrontal cortex, the anterior cingulate, 
#' the thalamus, and the addition of some brain nuclei.
#' 
#' @docType data
#' @name aal3
#' @keywords datasets
#' @family ggseg_atlases ggseg3d_atlases
#' #'  
#' @references Rolls, E. T., Huang, C. C., Lin, C. P., Feng, J., & Joliot, M.
#'             Automated anatomical labelling atlas 3.
#'             Neuroimage, 2020, 206.
#'             (\href{https://pubmed.ncbi.nlm.nih.gov/31521825/}{PubMed})
#'             
#'             Rolls ET, Joliot M & Tzourio-Mazoyer N.
#'             Implementation of a new parcellation of the orbitofrontal cortex in the automated anatomical labeling atlas.
#'             NeuroImage 2015, 122: 1-5.
#'             
#'             (\href{https://pubmed.ncbi.nlm.nih.gov/26241684/}{PubMed})
#'             N. Tzourio-Mazoyer, B. Landeau, D. Papathanassiou, F. Crivello, O. Étard, N. Delcroix, B. Mazoyer, and M. Joliot.
#'             Automated Anatomical Labeling of Activations in SPM Using a Macroscopic Anatomical Parcellation of the MNI MRI Single-Subject Brain.
#'             NeuroImage 2002, 15 :273-289.
#'             (\href{https://pubmed.ncbi.nlm.nih.gov/11771995/}{PubMed})
#'     
#'     
#' \itemize{
#'   \item \code{aal3_cor2d}: cortical AAL3 atlas (2D polygon ggseg atlas).
#'   \item \code{aal3_cor3d}: cortical AAL3 atlas (3D ggseg3d mesh atlas).
#'   \item \code{aal3_bg2d}: basal ganglia AAL3 atlas (2D polygon ggseg atlas).
#'   \item \code{aal3_bg3d}: basal ganglia AAL3 atlas (3D ggseg3d mesh atlas).
#'   \item \code{aal3_cer2d}: cerebellar AAL3 atlas (2D polygon ggseg atlas).
#'   \item \code{aal3_cer3d}: cerebellar AAL3 atlas (3D ggseg3d mesh atlas).
#' }
#'
#' @import ggseg
#' @import ggseg3d
#' @rdname aal3
#' @examples
#' # Load and plot the cortical 2D atlas
#' data(aal3_cor2d)
#' plot(aal3_cor2d)
#'
#' # Load and plot the cortical 3D atlas
#' data(aal3_cor3d)
#' ggseg3d(atlas = aal3_cor3d)
#'
#' # Load and plot the basal ganglia 2D atlas
#' data(aal3_bg2d)
#' plot(aal3_bg2d)
#'
#' # Load and plot the basal ganglia 3D atlas
#' data(aal3_bg3d)
#' ggseg3d(atlas = aal3_bg3d)
#'
#' # Load and plot the cerebellar 2D atlas
#' data(aal3_cer2d)
#' plot(aal3_cer2d)
#'
#' # Load and plot the cerebellar 3D atlas
#' data(aal3_cer3d)
#' ggseg3d(atlas = aal3_cer3d)
"aal3_cor2d"

#' @rdname aal3
"aal3_cor3d"

#' @rdname aal3
"aal3_bg2d"

#' @rdname aal3
"aal3_bg3d"

#' @rdname aal3
"aal3_cer2d"

#' @rdname aal3
"aal3_cer3d"



