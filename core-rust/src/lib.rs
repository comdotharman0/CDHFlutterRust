/// Adds two 32-bit integers using wrapping arithmetic.
pub fn add(left: i32, right: i32) -> i32 {
    left.wrapping_add(right)
}

#[cfg(test)]
mod tests {
    use super::add;

    #[test]
    fn adds_values() {
        assert_eq!(add(20, 22), 42);
    }

    #[test]
    fn wraps_at_the_integer_boundary() {
        assert_eq!(add(i32::MAX, 1), i32::MIN);
    }
}
