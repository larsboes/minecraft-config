//! The grid, arrow and result occupy the first six columns of three rows.
//! Use the same mapping for display and input, including a partial final row.
pub struct Ingredients {
    pub columns: usize,
    pub cells: usize,
}

impl Ingredients {
    pub fn pages(&self, slots: usize) -> usize {
        slots.div_ceil(self.cells - 18)
    }

    pub fn index(&self, cell: usize, page: usize) -> Option<usize> {
        if cell >= self.cells {
            return None;
        }
        let row = cell / self.columns;
        if row < 3 && cell % self.columns < 6 {
            return None;
        }
        Some(page * (self.cells - 18) + cell - (row + 1).min(3) * 6)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn each_stack_once_and_no_overlap() {
        for (columns, cells) in [(9, 27), (9, 45), (9, 54), (12, 81), (14, 108), (15, 120)] {
            let layout = Ingredients { columns, cells };
            let mut seen = Vec::new();
            for page in 0..layout.pages(cells) {
                for cell in 0..cells + 9 {
                    if let Some(i) = layout.index(cell, page) {
                        assert!(cell < cells && (cell / columns >= 3 || cell % columns >= 6));
                        if i < cells {
                            seen.push(i);
                        }
                    }
                }
            }
            assert_eq!(seen, (0..cells).collect::<Vec<_>>());
        }
    }
}
