//! Both views keep the same storage indices. The bench follows the nine controls.
pub const CONTROLS: usize = 9;
pub const BENCH: usize = 12;

// The upstream chest view addresses its grid as three rows of nine and its
// decoration, arrow and result as cells 12..14. Pack those into a 3×4 panel.
pub fn cell(capacity: usize, original: usize) -> usize {
    let offset = match original {
        12..=14 => original - 3,
        _ => original / 9 * 3 + original % 9,
    };
    capacity + CONTROLS + offset
}

pub struct Layout {
    pub width: f32,
    pub height: f32,
    pub inventory_x: f32,
    pub inventory_y: f32,
    pub slots: Vec<Option<[f32; 2]>>,
}

pub fn layout(capacity: usize, columns: usize, height: f32) -> Layout {
    let rows = capacity.div_ceil(columns);
    let pitch = ((height - 110.) / rows as f32).floor().clamp(16., 18.);
    let width = (columns.max(15) * 18 + 24) as f32;
    let inventory_y = 30. + rows as f32 * pitch;
    let mut slots = Vec::with_capacity(capacity + CONTROLS + BENCH);
    for i in 0..capacity {
        let start = (width - columns as f32 * 18.) / 2. + 1.;
        slots.push(Some([
            start + (i % columns) as f32 * 18.,
            18. + (i / columns) as f32 * pitch,
        ]));
    }
    for (x, count) in [(8., CONTROLS), (width - 60., BENCH)] {
        for i in 0..count {
            let y = if i < 9 { (i / 3) as f32 * 18. } else { 58. };
            slots.push(Some([x + (i % 3) as f32 * 18., inventory_y + y]));
        }
    }
    Layout {
        width,
        height: inventory_y + 80.,
        inventory_x: (width - 162.) / 2. + 1.,
        inventory_y,
        slots,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn one_screen_including_inventory_and_last_stack() {
        for (capacity, columns) in [(27, 9), (45, 15), (54, 14), (81, 14), (108, 16), (120, 15)] {
            let mut cells = [0, 1, 2, 9, 10, 11, 18, 19, 20, 12, 13, 14].map(|i| cell(capacity, i));
            cells.sort();
            assert_eq!(
                cells.as_slice(),
                &(capacity + 9..capacity + 21).collect::<Vec<_>>()
            );
            for height in [240., 270., 310.] {
                let screen = layout(capacity, columns, height);
                assert!(screen.height <= height && screen.width <= 320.);
                assert_eq!(screen.slots.len(), capacity + 21);
                let mut boxes: Vec<_> = screen.slots.into_iter().map(Option::unwrap).collect();
                for row in [0., 18., 36., 58.] {
                    for col in 0..9 {
                        boxes.push([
                            screen.inventory_x + col as f32 * 18.,
                            screen.inventory_y + row,
                        ]);
                    }
                }
                for (i, &[x, y]) in boxes.iter().enumerate() {
                    assert!(
                        x >= 0. && y >= 0. && x + 16. <= screen.width && y + 16. <= screen.height
                    );
                    assert!(
                        boxes[..i]
                            .iter()
                            .all(|[a, b]| (x - a).abs() >= 16. || (y - b).abs() >= 16.)
                    );
                }
            }
        }
    }
}
