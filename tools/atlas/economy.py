"""Read both saved and live village scores against the pack's generated tables."""


def label(item):
    return item.replace("_", " ").title()


def forecast(catalog, state, *, live=False):
    level = state.get("level", 0)
    levels = catalog["levels"]
    if not 1 <= level <= len(levels) or "villagers" not in state:
        return {}
    spec = catalog["specs"][state.get("spec", 0)]
    earned = [
        b
        for i, b in enumerate(catalog["benefits"])
        if state.get("bld_mask", 0) & (1 << i)
    ]
    shortages, jobs = [], []
    for i, profession in enumerate(catalog["jobs"]):
        count = state.get(f"n{i}", 0)
        limit = state.get(f"l{i}", 0) - 1
        focus = state.get(f"f{i}", 0)
        if count < limit:
            shortages.append(f"{profession['label']}: {limit - count} vacant")
        if 0 <= limit < count:
            shortages.append(f"{profession['label']}: {count - limit} over limit")
        staff = count if limit < 0 else min(limit, count)
        bonus = sum(profession["id"] in b["jobs"] for b in [spec, *earned])
        job = {
            **profession,
            "count": count,
            "limit": limit,
            "focus": "",
            "route": bool(state.get(f"r{i}")),
        }
        for key, tier in [
            ("daily", level - 1),
            ("nextDaily", min(level, len(levels) - 1)),
        ]:
            table = catalog["yields"][tier][i]
            weights = [
                g["weight"] * (2 if focus == j else 1) for j, g in enumerate(table, 1)
            ]
            total = sum(weights)
            units = sum(
                w * (g["min"] + g["max"]) for w, g in zip(weights, table, strict=True)
            ) / (2 * total)
            rolls = staff * (levels[tier]["perDay"] + bonus)
            job[key] = round(units * min(catalog["maxRolls"], rolls), 2)
            if key == "daily":
                if rolls >= catalog["maxRolls"]:
                    shortages.append(f"{profession['label']}: at roll cap")
                goods = []
                for j, (g, w) in enumerate(zip(table, weights, strict=True), 1):
                    if not w:
                        continue
                    name = ("Enchanted " if g.get("modifier") else "") + label(
                        g["item"]
                    )
                    if j == focus:
                        job["focus"] = name
                    goods.append(
                        {
                            "label": name,
                            "min": g["min"],
                            "max": g["max"],
                            "chance": round(100 * w / total, 2),
                        }
                    )
                if live:
                    job["goods"] = goods
        jobs.append(job)
    req = state.get("req", 0)
    project = state.get("bld_active", 0)
    request = catalog["requests"][req - 1] if req else ""
    if request:
        shortages.append("Requested: " + request)
    result = {
        "level": level,
        "villagers": state["villagers"],
        "workers": state.get("workers", 0),
        "production": round(sum(j["daily"] for j in jobs), 1),
        "jobs": jobs,
        "specialty": spec["label"],
        "bonuses": [b["label"] for b in earned],
        "shortages": shortages,
        "request": request,
        "active": catalog["buildings"][project - 1]["id" if live else "label"]
        if project
        else "",
        "stage": state.get("bld_stage", 0),
    }
    if "days" in state:
        result["days"] = min(max(0, state["days"]), levels[level - 1]["maxDays"])
    if live:
        result.update(
            specialties=catalog["specs"],
            refresh=state["refresh"],
            trades=[
                {
                    "id": t["id"],
                    "give": label(t["giveItem"]),
                    "get": label(t["getItem"]),
                    "cost": t["giveCount"],
                    "amount": t["getCount"],
                    "permanent": t["permanent"],
                    "available": state[f"t{i}"],
                }
                for i, t in enumerate(catalog["trades"])
                if state[f"t{i}"] >= 0 and t["minLevel"] <= level
            ],
        )
    return result
