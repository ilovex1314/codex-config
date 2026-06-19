# Frontend Contract

Required routes:
- `/dayXX/series`
- `/dayXX/concepts`
- `/dayXX/architecture`
- `/dayXX/practice`
- `/dayXX/review`

Required interaction:
- Series cards navigate to Day pages and mark the current Day active.
- Module tabs have no misleading labels; clicking them scrolls to the matching section and updates active state.
- Scroll-driven active state must not override a programmatic tab click during smooth scroll.

Required localStorage review features:
- Save current answers.
- Reset current attempt.
- Complete attempt into history.
- View history.
- Delete history entries.
- Export history.
- Map wrong answers to weak concepts and reinforcement advice.

Required tests:
- Route normalization.
- Series navigation.
- Tab click route and active state.
- Scroll active state.
- Programmatic scroll does not revert selected route.
- Lesson data concept coverage.
- Review storage behavior.
