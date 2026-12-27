//! Horizon omits the ingredients and result of custom crafting serializers.
//! Use the registered recipe's own pattern. Never replace the actual craft.
use super::{Builder, Disp, Rec, Recipe, grid_rec};

pub(super) fn tier(r: &Recipe) -> bool {
    r.id.starts_with("sophisticatedbackpacks:")
        && r.json["type"] == "sophisticatedcore:upgrade_next_tier"
}

pub(super) fn display(b: &mut Builder<'_>, cat: usize, r: &Recipe) -> Option<Rec> {
    let rows = r.json["pattern"].as_array()?;
    let keys = r.json["key"].as_object()?;
    let mut grid = vec![vec![]; 9];
    for (y, row) in rows.iter().enumerate() {
        for (x, symbol) in row.as_str()?.chars().enumerate() {
            if x >= 3 || y >= 3 {
                return None;
            }
            if symbol == ' ' {
                continue;
            }
            let cell = &mut grid[y * 3 + x];
            for item in keys.get(&symbol.to_string())?.as_array()? {
                cell.push(Disp::plain(b.key(item.as_str()?)?, 1));
            }
            if cell.is_empty() {
                return None;
            }
        }
    }
    let result = &r.json["result"];
    let key = b.key(result["id"].as_str()?)?;
    let count = u32::try_from(result["count"].as_u64().unwrap_or(1)).ok()?;
    // Custom recipes have no placement information. Don't offer a broken + button.
    grid_rec(
        cat,
        r.id.clone(),
        grid,
        vec![Disp::plain(key, count)],
        false,
    )
}
