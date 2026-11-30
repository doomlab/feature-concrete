# Where the large, untracked data lives (OpenSubtitles dumps, etc.).
#
# Set RESEARCH_DATA_DIR in a gitignored .Renviron at the project root (copy
# .Renviron.example) and restart R. The folder layout is described in the
# README at the top of that folder.

research_data_dir <- function() {
  d <- Sys.getenv("RESEARCH_DATA_DIR", unset = "")
  if (!nzchar(d)) {
    stop("RESEARCH_DATA_DIR is not set. Copy .Renviron.example to .Renviron ",
         "and restart R.", call. = FALSE)
  }
  if (!dir.exists(d)) {
    stop("RESEARCH_DATA_DIR is set to '", d, "' but that folder does not ",
         "exist. Is the external drive connected?", call. = FALSE)
  }
  d
}

# OpenSubtitles2024 monolingual dump: <root>/open_subs/<lang>/<lang>.txt
subs_path <- function(lang = "en") {
  p <- file.path(research_data_dir(), "open_subs", lang, paste0(lang, ".txt"))
  if (!file.exists(p)) {
    stop("No subtitle text at ", p, ". Download it with ML-One-Network's ",
         "02-Stimuli/01_subs_count.rmd (lang_code <- \"", lang, "\").",
         call. = FALSE)
  }
  p
}
