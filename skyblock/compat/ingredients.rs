//! Where a backpack's slots are: storage, then the sort button and the upgrades, then the crafting panel.
pub const CONTROLS: usize = 9;
pub const BENCH: usize = 12;
/// After the nine cells of the grid. `MARK` is hidden: it tells the screen what the panel shows.
pub const CLEAR: usize = 9;
pub const MARK: usize = 10;
pub const OUT: usize = 11;
/// The game rejects a screen that leaves a slot without a place.
const HIDDEN: [f32; 2] = [-10_000., -10_000.];

pub struct Layout {
    pub width: f32,
    pub height: f32,
    pub inventory_x: f32,
    pub inventory_y: f32,
    pub slots: Vec<Option<[f32; 2]>>,
}

pub fn layout(capacity: usize, columns: usize, upgrades: usize, height: f32) -> Layout {
    let rows = capacity.div_ceil(columns);
    let pitch = ((height - 110.) / rows as f32).floor().clamp(16., 18.);
    let width = (columns.max(15) * 18 + 24) as f32;
    let inventory_y = 30. + rows as f32 * pitch;
    let mut slots = Vec::with_capacity(capacity + CONTROLS + BENCH);
    let start = (width - columns as f32 * 18.) / 2. + 1.;
    for i in 0..capacity {
        slots.push(Some([start + (i % columns) as f32 * 18., 18. + (i / columns) as f32 * pitch]));
    }
    let third = |x: f32, i: usize| Some([x + (i % 3) as f32 * 18., inventory_y + if i < 9 { (i / 3) as f32 * 18. } else { 58. }]);
    slots.extend((0..CONTROLS).map(|i| if i <= upgrades { third(8., i) } else { Some(HIDDEN) }));
    slots.extend((0..BENCH).map(|i| if i != MARK { third(width - 60., i) } else { Some(HIDDEN) }));
    Layout { width, height: inventory_y + 80., inventory_x: (width - 162.) / 2. + 1., inventory_y, slots }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn one_screen_including_inventory_and_last_stack() {
        for (capacity, columns, upgrades) in [(27, 9, 1), (45, 15, 1), (54, 14, 2), (81, 14, 3), (108, 16, 5), (120, 15, 7)] {
            for height in [240., 270., 310.] {
                let screen = layout(capacity, columns, upgrades, height);
                assert!(screen.height <= height && screen.width <= 320.);
                assert_eq!(screen.slots.len(), capacity + CONTROLS + BENCH);
                assert!(screen.slots.iter().all(Option::is_some));
                assert_eq!(screen.slots[capacity + CONTROLS + MARK], Some(HIDDEN));
                let mut boxes: Vec<_> = screen.slots.into_iter().flatten().filter(|at| *at != HIDDEN).collect();
                assert_eq!(boxes.len(), capacity + 1 + upgrades + BENCH - 1);
                for row in [0., 18., 36., 58.] {
                    for col in 0..9 {
                        boxes.push([screen.inventory_x + col as f32 * 18., screen.inventory_y + row]);
                    }
                }
                for (i, &[x, y]) in boxes.iter().enumerate() {
                    assert!(x >= 0. && y >= 0. && x + 16. <= screen.width && y + 16. <= screen.height);
                    assert!(boxes[..i].iter().all(|[a, b]| (x - a).abs() >= 16. || (y - b).abs() >= 16.));
                }
            }
        }
    }
}
