//! The list of a cooking upgrade is a queue: the first item cooks first. It never has gaps.

/// What an upgrade cooks.
#[derive(Clone, Copy, Debug, PartialEq)]
pub enum Mode {
    /// The list in its order, then other raw ores and food.
    First,
    Only,
    /// Everything but the list.
    Not,
}

impl Mode {
    pub fn next(self, listed: bool) -> Mode {
        match self {
            // An empty list has no order, so both ways to use it are the same.
            Mode::First if listed => Mode::Only,
            Mode::First | Mode::Only => Mode::Not,
            Mode::Not => Mode::First,
        }
    }
}

/// Puts `item` at place `at`, or moves it there. False when the list is full.
pub fn put<T: PartialEq>(list: &mut Vec<T>, at: usize, item: T, max: usize) -> bool {
    let old = list.iter().position(|x| *x == item);
    if let Some(old) = old {
        list.remove(old);
    } else if list.len() >= max {
        return false;
    }
    list.insert(at.min(list.len()), item);
    true
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn moves_and_adds() {
        let mut list = vec!["iron", "gold", "beef"];
        assert!(put(&mut list, 0, "beef", 4));
        assert_eq!(list, ["beef", "iron", "gold"]);
        assert!(put(&mut list, 9, "beef", 4));
        assert_eq!(list, ["iron", "gold", "beef"]);
        assert!(put(&mut list, 1, "sand", 4));
        assert_eq!(list, ["iron", "sand", "gold", "beef"]);
        // A full list still moves its own items.
        assert!(!put(&mut list, 0, "clay", 4));
        assert!(put(&mut list, 0, "gold", 4));
        assert_eq!(list, ["gold", "iron", "sand", "beef"]);
    }

    #[test]
    fn every_mode_is_one_click_from_the_last() {
        assert_eq!([Mode::First, Mode::Only, Mode::Not].map(|m| m.next(true)), [Mode::Only, Mode::Not, Mode::First]);
        assert_eq!([Mode::First, Mode::Not].map(|m| m.next(false)), [Mode::Not, Mode::First]);
    }
}
