def validate_pack_weekday_schedule(value: object) -> dict[str, list[int]]:
    if value is None:
        return {}
    if not isinstance(value, dict):
        raise ValueError("Learning-pack weekday schedule is invalid.")
    schedule = {}
    for pack_id, days in value.items():
        if (
            not isinstance(pack_id, str)
            or not pack_id
            or not isinstance(days, list)
            or any(
                isinstance(day, bool) or not isinstance(day, int) or not 0 <= day <= 6
                for day in days
            )
            or len(set(days)) != len(days)
        ):
            raise ValueError("Learning-pack weekday schedule is invalid.")
        schedule[pack_id] = sorted(days)
    return schedule
