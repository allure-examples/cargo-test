use allure_cargotest::{allure_test, step};

use cargo_test::add;

#[allure_test]
#[test]
fn adds_numbers() {
    let result = add_numbers(2, 2);

    assert_eq!(result, 4);
}

#[step]
fn add_numbers(left: u32, right: u32) -> u32 {
    add(left, right)
}

