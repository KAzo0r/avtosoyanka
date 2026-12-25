# Demo verification — 25 December 2026
- 24 slots loaded through the Vite proxy and real PostgreSQL.
- Entry and duplicate rejection (409) passed.
- Node server restart preserved the active session in `sessiyalar`.
- Exit calculated 3,000 UZS and freed the slot.
- Browser UI entry/exit worked. At 390px viewport, scroll width = 390px.
- Vite production build passed.
- Test records are synthetic and removed from the local demo database.
- Native psql 19.0 successfully executed SELECT * FROM sessiyalar. Official EDB archive checksum verified; psql installed locally only.
