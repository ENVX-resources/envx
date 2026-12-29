startupmessage <- function() {
  msg <- c(
    paste0(
      "\nWelcome to:\n",
      " _____  _   _  _   _ __   __
|  ___|| \\ | || | | |\\ \\ / /
| |__  |  \\| || | | | \\ V /
|  __| | . ` || | | | /   \\
| |___ | |\\  |\\ \\_/ // /^\\ \\
\\____/ \\_| \\_/ \\___/ \\/   \\/  version ",
      utils::packageVersion("envx")
    ),
    "\n\nFor tutorials, type `list_tutorials()`\n"
  )
  return(msg)
}

.onAttach <- function(lib, pkg) {
  msg <- startupmessage()
  if (!interactive()) {
    msg[1] <- paste("Package 'envx' version", utils::packageVersion("envx"))
  }
  packageStartupMessage(msg)
  invisible()
}
