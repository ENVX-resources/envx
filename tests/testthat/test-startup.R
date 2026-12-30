test_that("interactive message contains every section", {
  local_reproducible_output(unicode = TRUE, width = 80)
  msg <- startup_message(is_interactive = TRUE)

  expect_length(msg, 1)
  expect_match(msg, as.character(utils::packageVersion("envx")), fixed = TRUE)
  expect_match(msg, "ENVX1002/2001 companion", fixed = TRUE)
  expect_match(msg, "ENVX1002: [0-9]+ tutorials")
  expect_match(msg, "list_tutorials(2)", fixed = TRUE)
  expect_match(msg, "help(package = \"envx\")", fixed = TRUE)
  expect_match(msg, "Tip: ", fixed = TRUE)
  expect_no_match(msg, "\033", fixed = TRUE)
})

test_that("non-interactive message stays short", {
  msg <- startup_message(is_interactive = FALSE)
  expect_match(msg, "^Package 'envx' version ")
  expect_match(msg, "list_tutorials()", fixed = TRUE)
  expect_no_match(msg, "Getting started", fixed = TRUE)
})

test_that("logo columns line up", {
  local_reproducible_output(unicode = TRUE, width = 80)
  logo <- startup_logo("1.0.0")

  expect_length(logo, 5)
  expect_equal(nchar(logo[5]), 40)
  expect_equal(
    substr(logo, 15, 100)[2:4],
    c("envx 1.0.0", "ENVX1002/2001 companion", "University of Sydney")
  )
})

test_that("colour does not change the logo text", {
  local_reproducible_output(unicode = TRUE, width = 80)
  plain <- startup_logo("1.0.0")
  local_reproducible_output(
    crayon = TRUE, hyperlinks = FALSE, unicode = TRUE, width = 80
  )
  old <- options(cli.num_colors = 256L)
  on.exit(options(old), add = TRUE)
  coloured <- startup_logo("1.0.0")

  expect_true(all(cli::ansi_has_any(coloured)))
  expect_equal(as.character(cli::ansi_strip(coloured)), as.character(plain))
})

test_that("logo art is dropped without UTF-8 or in a narrow console", {
  local_reproducible_output(unicode = FALSE, width = 80)
  msg <- startup_message(is_interactive = TRUE)
  expect_true(all(utf8ToInt(msg) < 128))

  local_reproducible_output(unicode = TRUE, width = 30)
  expect_length(startup_logo("1.0.0"), 3)
})

test_that("tutorials are summarised by unit", {
  local_reproducible_output(unicode = FALSE)
  folders <- c(
    sprintf("ENVX1002 Week %02d Tutorial", 1:12),
    sprintf("ENVX2001 Wk%d Tutorial", c(1, 3, 4)),
    "ENVX3002 Revision",
    "other"
  )
  expect_equal(as.character(startup_tutorials(folders)), c(
    "Tutorials installed",
    "* ENVX1002: 12 tutorials (Weeks 1 to 12)",
    "* ENVX2001: 3 tutorials (Weeks 1, 3, 4)",
    "* ENVX3002: 1 tutorial"
  ))
  expect_length(startup_tutorials(character()), 0)
})

test_that("every tip can be reached", {
  tips <- vapply(0:9, function(i) as.character(startup_tip(i)), character(1))
  expect_false(anyNA(tips))
  expect_length(unique(tips), 10)
})

test_that("startup message leaves the random seed alone", {
  set.seed(1)
  before <- .Random.seed
  startup_message(is_interactive = TRUE)
  expect_identical(.Random.seed, before)
})
