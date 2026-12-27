//! Slot clicks as in a plain chest: the stack goes to the cursor, and only a Shift-click moves it across.
//! The menus keep their own storage, so the game leaves every click to the mod (`menu_clicked`).
//! Every function works on a copy. The caller saves the whole result at once or drops it.

/// Slots and a cursor. `room` is the full capacity of a slot for this item, or 0 when it refuses the item.
pub trait Table {
    type At: Copy + PartialEq;
    type Stack: Clone;
    fn get(&self, at: Self::At) -> Option<Self::Stack>;
    fn set(&mut self, at: Self::At, stack: Option<Self::Stack>);
    fn room(&self, at: Self::At, stack: &Self::Stack) -> u32;
    fn gives(&self, at: Self::At) -> bool;
    fn hand(&self) -> Option<Self::Stack>;
    fn set_hand(&mut self, stack: Option<Self::Stack>);
    /// The most that a cursor or a plain slot holds.
    fn max(&self, stack: &Self::Stack) -> u32;
    fn count(stack: &Self::Stack) -> u32;
    /// `stack` with another count. None for 0.
    fn with(stack: &Self::Stack, count: u32) -> Option<Self::Stack>;
    fn same(a: &Self::Stack, b: &Self::Stack) -> bool;
}

/// How many more of `stack` fit at `at`.
fn free<T: Table>(t: &T, at: T::At, stack: &T::Stack) -> u32 {
    match t.get(at) {
        None => t.room(at, stack),
        Some(there) if T::same(&there, stack) => t.room(at, stack).saturating_sub(T::count(&there)),
        Some(_) => 0,
    }
}

fn add<T: Table>(t: &mut T, at: T::At, stack: &T::Stack, n: u32) {
    let has = t.get(at).map_or(0, |s| T::count(&s));
    t.set(at, T::with(stack, has + n));
}

/// A left or right click.
pub fn pickup<T: Table>(t: &mut T, at: T::At, right: bool) {
    let (hand, there) = (t.hand(), t.get(at));
    match (hand, there) {
        (None, Some(there)) if t.gives(at) => {
            let stack = T::count(&there).min(t.max(&there));
            let take = if right { stack.div_ceil(2) } else { stack };
            t.set_hand(T::with(&there, take));
            t.set(at, T::with(&there, T::count(&there) - take));
        }
        (Some(hand), Some(there)) if !T::same(&hand, &there) => {
            // One slot can hold more than the cursor. Such a stack stays.
            if t.gives(at) && T::count(&there) <= t.max(&there) && t.room(at, &hand) >= T::count(&hand) {
                t.set(at, Some(hand));
                t.set_hand(Some(there));
            }
        }
        (Some(hand), _) => {
            let want = if right { 1 } else { T::count(&hand) };
            let n = want.min(free(t, at, &hand));
            if n > 0 {
                add(t, at, &hand, n);
                t.set_hand(T::with(&hand, T::count(&hand) - n));
            }
        }
        _ => {}
    }
}

/// Puts up to `n` of `stack` into `to`: onto the same item first, then into empty slots. How many went in.
pub fn fill<T: Table>(t: &mut T, stack: &T::Stack, n: u32, to: &[T::At]) -> u32 {
    let mut left = n;
    for empty in [false, true] {
        for &at in to {
            if left > 0 && t.get(at).is_none() == empty {
                let put = left.min(free(t, at, stack));
                if put > 0 {
                    add(t, at, stack, put);
                    left -= put;
                }
            }
        }
    }
    n - left
}

/// A Shift-click: one stack from `from` into `to`. How many moved.
pub fn send<T: Table>(t: &mut T, from: T::At, to: &[T::At]) -> u32 {
    let Some(stack) = t.get(from).filter(|_| t.gives(from)) else { return 0 };
    let moved = fill(t, &stack, T::count(&stack).min(t.max(&stack)), to);
    t.set(from, T::with(&stack, T::count(&stack) - moved));
    moved
}

/// A number key or the offhand key: `at` and the inventory slot `key` change places.
pub fn swap<T: Table>(t: &mut T, at: T::At, key: T::At) {
    if at == key {
        return;
    }
    let (here, other) = (t.get(at), t.get(key));
    let fits = |to: T::At, s: &Option<T::Stack>| s.as_ref().is_none_or(|s| t.room(to, s) >= T::count(s));
    let free = |from: T::At, s: &Option<T::Stack>| s.is_none() || t.gives(from);
    if !free(at, &here) || !free(key, &other) || !fits(at, &other) {
        return;
    }
    match (&here, &other) {
        // Too many for one plain slot: a stack leaves and the rest stays.
        (Some(s), None) if T::count(s) > t.max(s) => {
            let n = t.max(s).min(t.room(key, s));
            t.set(key, T::with(s, n));
            t.set(at, T::with(s, T::count(s) - n));
        }
        _ if fits(key, &here) => {
            t.set(at, other);
            t.set(key, here);
        }
        _ => {}
    }
}

/// Q over a slot: what falls to the ground.
pub fn throw<T: Table>(t: &mut T, at: T::At, all: bool) -> Option<T::Stack> {
    let stack = t.get(at).filter(|_| t.gives(at) && t.hand().is_none())?;
    let n = if all { T::count(&stack).min(t.max(&stack)) } else { 1 };
    t.set(at, T::with(&stack, T::count(&stack) - n));
    T::with(&stack, n)
}

/// The end of a drag: the cursor spread evenly over `over`, or one each.
pub fn spread<T: Table>(t: &mut T, over: &[T::At], one: bool) {
    let Some(hand) = t.hand() else { return };
    let held = T::count(&hand);
    let mut to: Vec<T::At> = Vec::new();
    for &at in over {
        if to.len() < held as usize && !to.contains(&at) && free(t, at, &hand) > 0 {
            to.push(at);
        }
    }
    let each = if one { 1 } else { held / (to.len() as u32).max(1) };
    let mut left = held;
    for at in to {
        let n = each.min(left).min(free(t, at, &hand));
        add(t, at, &hand, n);
        left -= n;
    }
    t.set_hand(T::with(&hand, left));
}

/// A double click: the cursor fills up from `from`, partial stacks first.
pub fn collect<T: Table>(t: &mut T, from: &[T::At]) {
    let Some(hand) = t.hand() else { return };
    let max = t.max(&hand);
    let mut held = T::count(&hand);
    for full in [false, true] {
        for &at in from {
            let Some(there) = t.get(at).filter(|s| T::same(s, &hand) && t.gives(at)) else { continue };
            let n = T::count(&there);
            if held < max && (n >= max) == full {
                let take = n.min(max - held);
                t.set(at, T::with(&there, n - take));
                held += take;
            }
        }
    }
    t.set_hand(T::with(&hand, held));
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Slots 0..4 are a bag that holds four stacks each, 4..8 plain slots, 8 a result that takes nothing.
    #[derive(Clone, Debug, PartialEq)]
    struct Desk {
        slots: Vec<Option<(char, u32)>>,
        hand: Option<(char, u32)>,
    }

    impl Table for Desk {
        type At = usize;
        type Stack = (char, u32);
        fn get(&self, at: usize) -> Option<(char, u32)> {
            self.slots[at]
        }
        fn set(&mut self, at: usize, stack: Option<(char, u32)>) {
            self.slots[at] = stack;
        }
        fn room(&self, at: usize, stack: &(char, u32)) -> u32 {
            match at {
                0..4 if stack.0 == 'x' => 0,
                0..4 => self.max(stack) * 4,
                4..8 => self.max(stack),
                _ => 0,
            }
        }
        fn gives(&self, at: usize) -> bool {
            at < 8
        }
        fn hand(&self) -> Option<(char, u32)> {
            self.hand
        }
        fn set_hand(&mut self, stack: Option<(char, u32)>) {
            self.hand = stack;
        }
        fn max(&self, stack: &(char, u32)) -> u32 {
            if stack.0 == 't' { 1 } else { 64 }
        }
        fn count(stack: &(char, u32)) -> u32 {
            stack.1
        }
        fn with(stack: &(char, u32), count: u32) -> Option<(char, u32)> {
            (count > 0).then_some((stack.0, count))
        }
        fn same(a: &(char, u32), b: &(char, u32)) -> bool {
            a.0 == b.0
        }
    }

    fn desk(slots: &[(usize, char, u32)], hand: Option<(char, u32)>) -> Desk {
        let mut d = Desk { slots: vec![None; 9], hand };
        for &(at, c, n) in slots {
            d.slots[at] = Some((c, n));
        }
        d
    }

    #[test]
    fn a_plain_click_uses_the_cursor() {
        let mut d = desk(&[(0, 'a', 200), (4, 'b', 9)], None);
        pickup(&mut d, 0, false);
        assert_eq!((d.slots[0], d.hand), (Some(('a', 136)), Some(('a', 64))));
        pickup(&mut d, 4, false);
        assert_eq!((d.slots[4], d.hand), (Some(('a', 64)), Some(('b', 9))));
        pickup(&mut d, 0, false);
        assert_eq!((d.slots[0], d.hand), (Some(('a', 136)), Some(('b', 9))), "too many for the cursor");
        pickup(&mut d, 5, true);
        assert_eq!((d.slots[5], d.hand), (Some(('b', 1)), Some(('b', 8))));
        pickup(&mut d, 5, false);
        pickup(&mut d, 5, true);
        assert_eq!((d.slots[5], d.hand), (Some(('b', 4)), Some(('b', 5))), "the bigger half");
    }

    #[test]
    fn refused_items_stay_on_the_cursor() {
        let mut d = desk(&[(0, 'a', 3), (8, 'a', 1)], Some(('x', 5)));
        let before = d.clone();
        for at in [0, 1, 8] {
            pickup(&mut d, at, false);
            pickup(&mut d, at, true);
        }
        spread(&mut d, &[0, 1, 2, 8], false);
        assert_eq!(d, before);
    }

    #[test]
    fn shift_moves_one_stack_and_merges_first() {
        let mut d = desk(&[(0, 'a', 200), (5, 'a', 60)], None);
        assert_eq!(send(&mut d, 0, &[4, 5]), 64);
        assert_eq!((d.slots[0], d.slots[4], d.slots[5]), (Some(('a', 136)), Some(('a', 60)), Some(('a', 64))));
        assert_eq!(send(&mut d, 8, &[4]), 0);
    }

    #[test]
    fn number_keys_swap() {
        let mut d = desk(&[(0, 'a', 200), (4, 'b', 2), (5, 'x', 1)], None);
        swap(&mut d, 0, 4);
        assert_eq!(d.slots[4], Some(('b', 2)), "200 do not fit the hotbar");
        swap(&mut d, 0, 6);
        assert_eq!((d.slots[0], d.slots[6]), (Some(('a', 136)), Some(('a', 64))));
        swap(&mut d, 1, 5);
        assert_eq!(d.slots[5], Some(('x', 1)), "the bag refuses it");
        swap(&mut d, 1, 4);
        assert_eq!((d.slots[1], d.slots[4]), (Some(('b', 2)), None));
    }

    #[test]
    fn drags_and_double_clicks() {
        let mut d = desk(&[(4, 'a', 63), (5, 'b', 1)], Some(('a', 10)));
        spread(&mut d, &[4, 5, 6, 7, 6], false);
        assert_eq!((d.slots[4], d.slots[6], d.slots[7], d.hand), (Some(('a', 64)), Some(('a', 3)), Some(('a', 3)), Some(('a', 3))));
        spread(&mut d, &[6, 7], true);
        assert_eq!((d.slots[6], d.slots[7], d.hand), (Some(('a', 4)), Some(('a', 4)), Some(('a', 1))));
        collect(&mut d, &[4, 5, 6, 7]);
        assert_eq!((d.slots[4], d.slots[6], d.slots[7], d.hand), (Some(('a', 9)), None, None, Some(('a', 64))));
    }

    #[test]
    fn random_clicks_keep_every_item() {
        let mut seed = 11_u32;
        let mut next = |n: u32| {
            seed = seed.wrapping_mul(1_103_515_245).wrapping_add(12345);
            (seed >> 16) % n
        };
        let total = |d: &Desk, c| d.slots.iter().chain([&d.hand]).flatten().filter(|s| s.0 == c).map(|s| s.1).sum::<u32>();
        for _ in 0..300 {
            let mut d = desk(&[(0, 'a', 1 + next(256)), (1, 'b', 1 + next(256)), (4, 'x', 1 + next(64)), (5, 't', 1), (6, 'a', 1 + next(64))], None);
            let before = ['a', 'b', 'x', 't'].map(|c| total(&d, c));
            let mut thrown = [0; 4];
            for _ in 0..60 {
                let (at, to) = (next(9) as usize, next(9) as usize);
                match next(7) {
                    0 | 1 => pickup(&mut d, at, next(2) == 0),
                    2 => _ = send(&mut d, at, if at < 4 { &[4, 5, 6, 7] } else { &[0, 1, 2, 3] }),
                    3 => swap(&mut d, at, 4 + to % 4),
                    4 => spread(&mut d, &[at, to, (at + to) % 9], next(2) == 0),
                    5 => collect(&mut d, &[0, 1, 2, 3, 4, 5, 6, 7]),
                    _ => {
                        if let Some((c, n)) = throw(&mut d, at, next(2) == 0) {
                            thrown[['a', 'b', 'x', 't'].iter().position(|k| *k == c).unwrap()] += n;
                        }
                    }
                }
                for (at, stack) in d.slots.iter().enumerate() {
                    assert!(stack.is_none_or(|s| s.1 > 0 && s.1 <= d.room(at, &s)));
                }
                assert!(d.hand.is_none_or(|s| s.1 > 0 && s.1 <= d.max(&s)));
            }
            for (i, c) in ['a', 'b', 'x', 't'].into_iter().enumerate() {
                assert_eq!(before[i], total(&d, c) + thrown[i]);
            }
        }
    }
}
