# APEX Motorsport — Car Race Simulator

A responsive top-down arcade racing simulator built with HTML Canvas, CSS and vanilla JavaScript.

## Features
- Real-time steering, acceleration, braking and nitro boost
- Three-lap sprint circuit and AI grid opponents
- Speedometer, lap timer, best lap and standings
- Keyboard and touch controls
- Race history stored in Supabase when configured; localStorage fallback

## Run locally
Open `index.html` in a modern browser, or run a static server:
```bash
npx serve .
```

## Controls
- W / ↑: accelerate
- S / ↓: brake
- A,D / ←,→: steer
- Space: nitro
- P: pause/resume

## Supabase setup
Run `supabase/schema.sql` in the Supabase SQL Editor. Configure the public browser client before `app.js` with:
```html
<script>window.APEX_SUPABASE={url:"YOUR_PROJECT_URL",anonKey:"YOUR_PUBLISHABLE_KEY"};</script>
<script src="app.js"></script>
```
Only use a publishable/anon key in the browser. Never expose a service-role key. Without configuration, race history is saved locally.

## Deploy
Import this GitHub repository into Vercel. The project is a static site; no build command is required.
