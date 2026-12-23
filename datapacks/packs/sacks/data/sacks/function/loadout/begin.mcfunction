# generated from sacks.manifest.ts - do not edit
$execute unless data storage sacks:loadouts p$(pid).active run data modify storage sacks:loadouts p$(pid).active set value 1
$data modify storage sacks:tmp lo.a set from storage sacks:loadouts p$(pid).active
$execute store success score #same sacks.calc if data storage sacks:loadouts p$(pid){active:$(t)}
$data modify storage sacks:tmp lo.s0 set value {n:0,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s1 set value {n:1,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s2 set value {n:2,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s3 set value {n:3,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s4 set value {n:4,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s5 set value {n:5,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s6 set value {n:6,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s7 set value {n:7,pid:$(pid),t:$(t)}
$data modify storage sacks:tmp lo.s8 set value {n:8,pid:$(pid),t:$(t)}
