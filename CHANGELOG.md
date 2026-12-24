# Changelog

## v1.0.3 - 24/12/2026 

### Parsing

- Fixed `removeCurlyBracesLimiters` mangling accented characters written with braces, such as `Mart{\'{\i}}n` or `Jos{\'{e}}`: closing braces were stripped from the end of the string, leaving unbalanced LaTeX. Braces belonging to LaTeX commands are now preserved, protective braces such as `{GW150914}` are still removed, and empty strings no longer raise an error.
