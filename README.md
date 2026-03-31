# Allure Example

> Example of Allure Report usage with `cargo test` and Rust.

- Learn more about Allure Report at https://allurereport.org
- [Documentation](https://allurereport.org/docs/) - discover official documentation for Allure Report
- [Questions and Support](https://github.com/orgs/allure-framework/discussions/categories/questions-support) - get help from the team and community
- [Official announcements](https://github.com/orgs/allure-framework/discussions/categories/announcements) - stay up to date with the latest updates
- [General Discussion](https://github.com/orgs/allure-framework/discussions/categories/general-discussion) - share ideas with the community

---

## Overview

This example shows the minimal configuration required to use `allure-cargotest`
with `cargo test`.

The project keeps the setup intentionally small:

- one Rust package
- one Allure dev-dependency
- one test annotated with `#[allure_test]`
- one helper function annotated with `#[step]`

## Configuration

Add the Allure integration as a test dependency:

```toml
[dev-dependencies]
allure-cargotest = "1.0.2"
```

`allure-cargotest` writes results to `target/allure-results` by default.

To use a custom results directory instead:

```bash
ALLURE_RESULTS_DIR=./allure-results cargo test
```

## Run the example

Execute the tests:

```bash
cargo test
```

Generate and open the report with Allure:

```bash
allure generate ./target/allure-results --output ./target/allure-report --clean
allure open ./target/allure-report
```

If you use a custom `ALLURE_RESULTS_DIR`, replace `./target/allure-results`
with that path in the report commands.

