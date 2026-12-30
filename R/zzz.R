.onAttach <- function(lib, pkg) {
  packageStartupMessage(startup_message())
  invisible()
}

# Build the text shown by library(envx). Scripts and rendered documents get a
# short version so that reports stay tidy.
startup_message <- function(is_interactive = interactive()) {
  version <- as.character(utils::packageVersion("envx"))

  if (!is_interactive) {
    return(paste0(
      "Package 'envx' version ", version,
      "\n\nFor tutorials, type `list_tutorials()`\n"
    ))
  }

  sections <- list(
    startup_logo(version),
    startup_tutorials(),
    startup_commands(),
    startup_tip()
  )
  sections <- Filter(length, sections)
  sections <- vapply(sections, paste, character(1), collapse = "\n")
  paste0("\n", paste(sections, collapse = "\n\n"), "\n")
}

# A tree with the package details beside it, underlined by the ground.
startup_logo <- function(version) {
  details <- c(
    paste(cli::style_bold("envx"), version),
    "ENVX1002/2001 companion",
    "University of Sydney"
  )
  if (!cli::is_utf8_output() || cli::console_width() < 40) {
    return(details)
  }

  # Drawn with ASCII stand-ins to keep this file ASCII only, then swapped for
  # block characters. The shrubs are part of the ground row so that consoles
  # with wide line spacing do not leave them floating.
  draw <- function(x) {
    chartr(
      "#^_[]1234567",
      "\u2588\u2580\u2584\u2590\u258c\u2581\u2582\u2583\u2584\u2585\u2586\u2587",
      x
    )
  }
  green <- function(x) cli::col_green(draw(x))
  trunk <- cli::make_ansi_style("#A0693A")(draw("[#]"))

  c(
    green("  __###__"),
    paste0(green(" #########    "), details[1]),
    paste0(green(" ^#######^    "), details[2]),
    paste0("    ", trunk, "       ", details[3]),
    paste0(
      green("1111"), trunk,
      green("111257631111111111111111111364111")
    )
  )
}

# Count the installed tutorials for each unit. This reads folder names only,
# which is much faster than learnr::available_tutorials().
startup_tutorials <- function(
    folders = list.dirs(
      system.file("tutorials", package = "envx"),
      full.names = FALSE, recursive = FALSE
    )) {
  folders <- grep("^ENVX[0-9]{4}", folders, value = TRUE)
  if (length(folders) == 0) {
    return(character())
  }

  by_unit <- split(folders, substr(folders, 1, 8))
  lines <- vapply(names(by_unit), function(unit) {
    n <- length(by_unit[[unit]])
    weeks <- format_weeks(by_unit[[unit]])
    paste0(
      cli::symbol$bullet, " ", unit, ": ", n,
      if (n == 1) " tutorial" else " tutorials",
      if (nzchar(weeks)) paste0(" (", weeks, ")")
    )
  }, character(1), USE.NAMES = FALSE)

  c(cli::style_bold("Tutorials installed"), lines)
}

# "Weeks 1 to 12" when consecutive, otherwise "Weeks 1, 3, 4"
format_weeks <- function(folders) {
  pattern <- "^.*(Week|Wk) ?([0-9]+).*$"
  weeks <- as.integer(sub(pattern, "\\2", grep(pattern, folders, value = TRUE)))
  weeks <- sort(unique(weeks))

  if (length(weeks) == 0) {
    ""
  } else if (length(weeks) == 1) {
    paste("Week", weeks)
  } else if (length(weeks) > 2 && all(diff(weeks) == 1)) {
    paste("Weeks", min(weeks), "to", max(weeks))
  } else {
    paste("Weeks", paste(weeks, collapse = ", "))
  }
}

startup_commands <- function() {
  commands <- c(
    "list_tutorials()" = "Choose from a menu",
    "list_tutorials(2)" = "Open tutorial 2",
    "check_version()" = "Check for updates",
    "help(package = \"envx\")" = "See all functions"
  )
  code <- names(commands)
  padding <- strrep(" ", max(nchar(code)) - nchar(code) + 2)

  # Make envx functions clickable in consoles that can run code from a link
  labels <- code
  if (isTRUE(cli::ansi_hyperlink_types()[["run"]])) {
    is_envx <- !startsWith(code, "help(")
    labels[is_envx] <- vapply(code[is_envx], function(x) {
      cli::format_inline(paste0("{.run [", x, "](envx::", x, ")}"))
    }, character(1))
  }

  c(
    cli::style_bold("Getting started"),
    paste0(
      cli::symbol$bullet, " ", cli::col_cyan(labels), padding, commands
    )
  )
}

# Pick a tip from the clock instead of sample(), which would change the random
# numbers students get after set.seed().
startup_tip <- function(time = Sys.time()) {
  tips <- c(
    "Press Tab to autocomplete names.",
    "Type ?mean to open the help page for mean().",
    "Press Ctrl+Enter (Cmd+Return on Mac) to run the current line.",
    "Press the up arrow in the console to bring back earlier commands.",
    "Work inside a project so that R can find your data files.",
    "Restart R often to check that your code runs from a clean start.",
    "Start with the first error message. Later ones often follow from it.",
    "R is case sensitive: Data and data are different names.",
    "Use str() to check the structure of your data after importing it.",
    "Plot your data before you run a test on it."
  )
  i <- as.integer(as.numeric(time) %% length(tips)) + 1L
  paste(cli::style_bold("Tip:"), tips[i])
}
