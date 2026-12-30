<!-- NEWS.md is maintained by https://cynkra.github.io/fledge, do not edit -->

# envx 0.0.0.9016 (2026-12-30)

## Features

- `library(envx)` now shows a tree banner, the tutorials installed, the main commands and a short tip.

## Bug fixes

- Tutorials no longer depend on packages that envx does not install.

- Exercises in the Week 9, 10 and 11 tutorials can now find their data.

- The Week 11 and 12 tutorials now have working download buttons for their data.

- `check_version()` now gives the correct command for updating envx.

### Corrections to tutorial content

- Week 3: Quarto option names, and the comparison of penguin bill lengths.

- Week 4: the tree height quiz question now asks about 70 to 82 feet.

- Week 5: the p-value in the koala example is 0.19, not 0.13.

- Week 6: normality is now checked separately for each breed.

- Weeks 7 and 8: normality is now checked on the paired differences, and the quiz question has changed to match.

- Week 11: the `rad_k` coefficient in the model equation, and changes in ESP are now given in percentage points.

- Week 12: the R-squared value of the transformed linear model.

- Fix typos across the tutorials.

## Chore

- Remove `download_button()`. Use `create_download_button()` instead.

- Make the package much smaller to download by compressing large images and removing an unused presentation.


# envx 0.0.0.9015 (2026-02-23)

- Same as previous version.


<!-- NEWS.md is maintained by https://fledge.cynkra.com, contributors should not edit this file -->

# envx 0.0.0.9014 (2025-03-19)

## Features

- Tutorial 4 is now complete.


# envx 0.0.0.9013 (2025-03-15)

## Bug fixes

- Missing download.

  add penguins.qmd example


# envx 0.0.0.9012 (2025-03-15)

## Bug fixes

- Standardise file naming.

  so that the tutorial will be in the correct position when listed


# envx 0.0.0.9011 (2025-03-15)

## Features

- Add check_version function for update notifications.

  Function compares local package version with GitHub repository version to inform users about available updates.

## Chore

- Update gitignore.

## Documentation

- Add version control and commit standards to contributing guide.

## Uncategorized

- Merge branch 'organise-tutorials'.

- Merge branch 'SY'.


# envx 0.0.0.9010 (2025-03-04)

## Features

- Update tutorials 1 and 2.

## Chore

- Update gitignore.


# envx 0.0.0.9009 (2025-02-24)

## Features

### tutorial-01

- Fix some typos, add more exercises.

- Add create_download_button function for file downloads in tutorials.

## Build system, external dependencies

### auto

- Namespace update.

## Chore

- Update ignores.

- Update gitignore.

### deps

- Add base64enc and remove downloadthis dependency.

- Project file updated (automatically).

## Documentation

- Add documentation for create_download_button function.

- Update ENVX1002 tutorials for weeks 7-11.

## Refactoring

- Update tutorial 9 to use create_download_button function.

### list_tutorials

- Remove interactive prompts and add direct tutorial access.

  - Add optional tutorial parameter for direct access
  - Remove interactive y/n prompts
  - Add input validation for tutorial numbers
  - Return tutorial data frame invisibly
  - Update documentation with examples

## data

- Add beetle dataset for week 8 tutorial.

## tutorials

- Add week 1 tutorial.

## Uncategorized

- Merge branch 'fix_download'.

- Merge remote-tracking branch 'origin/main'.


# envx 0.0.0.9008 (2025-02-20)

## Refactoring

### list_tutorials

- Remove interactive prompts and add direct tutorial access.

  - Add optional tutorial parameter for direct access
  - Remove interactive y/n prompts
  - Add input validation for tutorial numbers
  - Return tutorial data frame invisibly
  - Update documentation with examples


# envx 0.0.0.9007 (2025-02-18)

## Chore

- Project file updated (automatically).

## tutorials

- Add week 1 tutorial.


# envx 0.0.0.9006 (2024-05-09)

## tutorials

- Add week 12 tutorial.


# envx 0.0.0.9005 (2024-05-06)

## Bug fixes

- Rename folders to arrange tutorial list in proper order.

## tutorials

- Add week 11 tutorial.


# envx 0.0.0.9004 (2024-04-23)

## Bug fixes

- Add link to download file in Tutorial 9.


# envx 0.0.0.9003 (2024-04-23)

## tutorials

- Fix week 8 tutorial slightly.

- Added week 9 tutorial.


# envx 0.0.0.9002 (2024-04-08)

## tutorials

- Removed incorrect message in a quiz.


# envx 0.0.0.9001 (2024-04-08)

## Bug fixes

- Rename tutorial folders to prevent mixup between units.

- Clean up tutorial list display.

## Features

- Function to list and run a tutorial.

## Build system, external dependencies

- Update desc and namespace.

## Documentation

- Add link to contributing notes.

- Add contributing instructions.
