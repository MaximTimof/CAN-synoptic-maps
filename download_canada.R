library(httr)

ua <- "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/125.0.0.0 Safari/537.36"

now_utc <- as.POSIXct(format(Sys.time(), tz = "UTC"), tz = "UTC")
date_folder <- format(now_utc, "%Y-%m-%d")
time_tag <- format(now_utc, "%Y%m%d_%H%M")

file_path <- file.path("canada_maps", date_folder)
dir.create(file_path, recursive = TRUE, showWarnings = FALSE)

log_file <- file.path(file_path, "download_log.txt")
cat("Start:", format(now_utc, "%Y-%m-%d %H:%M:%S"), "\n", file = log_file, append = TRUE)

base_url <- "https://weather.gc.ca/data/analysis/"

files_in <- c(
  "jac00_100.gif",
  "951_100.gif",
  "935_100.gif",
  "941_100.gif"
)

names_out <- c(
  "Canada_SFC_jac00.gif",
  "Canada_SFC_951.gif",
  "Canada_SFC_935.gif",
  "Canada_SFC_941.gif"
)

downloaded <- 0

for (i in seq_along(files_in)) {
  url <- paste0(base_url, files_in[i])
  dest <- file.path(file_path, paste0(time_tag, "_", names_out[i]))
  
  res <- tryCatch(
    GET(url, user_agent(ua), write_disk(dest, overwrite = TRUE), timeout(25)),
    error = function(e) NULL
  )
  
  if (!is.null(res) && status_code(res) == 200 && file.size(dest) > 0) {
    downloaded <- downloaded + 1
    cat("Downloaded:", basename(dest), "\n", file = log_file, append = TRUE)
    Sys.sleep(1)
  } else {
    if (file.exists(dest)) unlink(dest)
    status_txt <- if (!is.null(res)) paste("HTTP", status_code(res)) else "Connection error"
    cat("Error [", files_in[i], "]:", status_txt, "\n", file = log_file, append = TRUE)
  }
}

cat("Total downloaded:", downloaded, "\n", file = log_file, append = TRUE)
print(paste("Скачано карт Канады:", downloaded))
