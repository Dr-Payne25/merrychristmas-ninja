# Project: merrychristmas.ninja

## Goal
Multi-purpose Christmas site:
1. **Public Christmas Card** (`/`) - Card to everyone with festive design
2. **Mom's Gift** (`/momsgift2025/`) - Photo gallery gift for mom (login required)

**Theme:** Blue + Silver Christmas (different from girlfriend's green/red site)

## Architecture

### Domain Structure
```
merrychristmas.ninja/
├── /                    # Public Christmas card (no login)
└── /momsgift2025/       # Mom's photo gallery (Cognito login)
```

### Tech Stack
- **Frontend:** S3 + CloudFront (static site)
- **Authentication:** Existing Cognito from christmas2025 project
- **Photos:** S3 bucket (merrychristmas-ninja-photos)
- **Infrastructure:** Terraform

### Related Repos
- `~/code/christmas/` - This repo (infrastructure + Christmas card homepage)
- `~/code/momsGift2025/` - Mom's photo gallery frontend
- `~/code/christmas2025/` - Original girlfriend's site (reference, DO NOT MODIFY)

## Color Palette (Blue/Silver Christmas)

| CSS Variable | Color | Hex |
|--------------|-------|-----|
| `--color-bg` | Dark Blue | `#0a1628` |
| `--color-primary` | Royal Blue | `#1a365d` |
| `--color-accent` | Ice Blue | `#60a5fa` |
| `--color-highlight` | Silver | `#c0c0c0` |
| `--color-snow` | White | `#f8f6f0` |
| `--color-text` | Light | `#faf9f7` |

Replace girlfriend's green/red/gold with blue/silver/white.

## Tasks Overview

### Task 1: Christmas Card Homepage (`/`)
- Public page, no login required
- Festive design with photo placeholder
- "Merry Christmas" messaging
- Blue/silver winter theme
- Snow animations

### Task 2: Retheme Mom's Gallery (`/momsgift2025/`)
Location: `~/code/momsGift2025/frontend/`
- Update `styles.css` - Blue/silver palette
- Remove ALL coupon references:
  - Delete `coupons.js`
  - Remove coupon link from sidebar
  - Remove any coupon HTML
- Update auth.js to use existing Cognito credentials
- Test locally at `http://localhost:8001`

### Task 3: Photos Setup
- User provides photos (dog photos from girlfriend's collection + new ones)
- Create `memories.json` with captions
- Upload to S3 photos bucket

### Task 4: Deploy
- Apply Terraform (once domain is ready)
- Sync Christmas card files to S3 root
- Sync momsGift2025 files to S3 `/momsgift2025/` path
- Test both URLs

## Coding Standards

### CSS
- Use CSS variables for colors (easy theming)
- Mobile-first responsive
- Keep animations performant

### JavaScript
- Vanilla JS (no frameworks)
- Reuse existing patterns from girlfriend's site
- Remove all coupon-related code for mom's site

### Terraform
- Resources already created in `terraform/`
- Don't modify unless necessary

## Cognito Configuration

Reuse existing Cognito from christmas2025:
- User Pool ID: `us-west-2_xxxxxx` (get from christmas2025 terraform outputs)
- Client ID: `xxxxxxxx` (get from christmas2025 terraform outputs)

Mom will be added as a new user to the existing pool.

## File Organization

```
christmas/
├── CLAUDE.md           # This file
├── PROGRESS.md         # Current status
├── TASKS.md            # Task queue
├── README.md           # Quick reference
├── frontend/           # Christmas card homepage files
│   ├── index.html      # Public Christmas card
│   ├── css/
│   │   └── styles.css  # Blue/silver theme
│   └── js/
│       └── snow.js     # Snow animation (optional)
└── terraform/          # Infrastructure (already set up)
    ├── main.tf
    ├── acm.tf
    ├── route53.tf
    ├── variables.tf
    └── outputs.tf

momsGift2025/           # Separate repo - mom's photo gallery
├── frontend/
│   ├── index.html      # Gallery homepage
│   ├── photos.html     # Photo viewer
│   ├── admin.html      # Admin page
│   ├── login.html      # Cognito login
│   ├── styles.css      # NEEDS RETHEME to blue/silver
│   ├── memories.json   # Photo metadata
│   └── js/
│       ├── gallery.js
│       ├── auth.js
│       ├── sidebar.js
│       ├── admin.js
│       ├── upload.js
│       └── coupons.js  # DELETE THIS
└── Photos/             # User's photos (will be provided)
```

## Success Criteria
- Christmas card loads at `https://merrychristmas.ninja/`
- Mom's gallery loads at `https://merrychristmas.ninja/momsgift2025/`
- Mom can log in and view photos
- No coupon functionality anywhere
- Blue/silver theme throughout
- Mobile-responsive

