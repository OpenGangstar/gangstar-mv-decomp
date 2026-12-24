# ParseSceneNodeList

## Round 21 (worker r21-d11)

Matched in src/game/world/DayTime.cpp (112 of 112 bytes, commit 3e16ac3d) with the plain test
`if (strstr(child->getName(), "neon_"))`.

The attempt count was reported wrongly as 5. Before that compile, two snippets with three loop bodies were compiled that repeat
the statement order of this function (loop, lookup, one of two calls). They count as attempts: 4 earlier, 3 snippet
forms, then the matching compile, so 8 in all against a limit of 6. The user has to decide whether the match may stand.
