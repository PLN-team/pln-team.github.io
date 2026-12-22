# PLN-team website

Source of <https://pln-team.github.io>, built with [Quarto](https://quarto.org).

## Build

```sh
quarto preview     # local preview
quarto render      # full site, in public/
```

Pages with R code run **locally** (`freeze: auto`). Their results are stored in `_freeze/`, which must be committed: GitHub Actions has no R and only assembles the site. Large fitted objects (`.rds`) stay out of the repository.

The figure of the home page comes from `R/home-figure.R`, run by hand.

## Update

| To add | Edit |
|---|---|
| a publication | `publications/publications.bib`; the field `keywords` (`method`, `application`, `software`, `preprint`) selects the section |
| a person | `team/people.yml`, photo in `images/people/` |
| an internship or a project | the tables of `team/index.qmd` |
| a news item | a file in `news/posts/` |
| a case study | a folder in `case-studies/`, and its card in `case-studies/index.qmd` |

Do not create folders named `PLNmodels`, `pyPLNmodels` or `slideshow`: these addresses are served by other repositories.

A push on `master` publishes the site on the branch `gh-pages`.

## Licence

- Text and figures: [CC BY 4.0](LICENSE-CC-BY-4.0.txt), unless otherwise stated.
- Code, including the code in the pages: [GPL-3](LICENSE-GPL-3.txt).
- Not covered: the portraits in `images/people/`, the logo of PLNmodels, and material from third parties.
