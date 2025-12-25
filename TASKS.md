# Task Queue & Completed Tasks

## Task Queue

### Task 1: Christmas Card Homepage
**Status:** ✅ COMPLETED
**Location:** `~/code/christmas/frontend/`

**Deliverables:**
- `frontend/index.html` - Public Christmas card page
- `frontend/css/styles.css` - Blue/silver winter theme
- `frontend/js/snow.js` - Snow animation (optional)

**Requirements:**
- Festive "Merry Christmas" design
- Photo placeholder (user provides image)
- Blue/silver color palette
- Snow/winter animations
- Mobile-responsive
- No login required

---

### Task 2: Retheme Mom's Gallery
**Status:** Pending (after Task 1)
**Location:** `~/code/momsGift2025/frontend/`

**Deliverables:**
- Update `styles.css` - Blue/silver palette
- Delete `coupons.js`
- Remove coupon references from HTML files
- Update sidebar navigation (remove Coupons link)
- Update auth.js with Cognito credentials

**Changes Required:**
1. CSS Variables - Replace green/red/gold with blue/silver/white
2. Background gradients - Blue tones instead of green
3. Accent colors - Ice blue instead of red
4. Remove all coupon code

---

### Task 3: Photos Setup
**Status:** Pending (waiting for user to provide photos)
**Location:** `~/code/momsGift2025/`

**Deliverables:**
- `frontend/memories.json` - Photo metadata with captions
- Upload photos to S3 bucket

**Requirements:**
- Dog photos from girlfriend's collection
- Additional photos user provides
- Captions for each photo

---

### Task 4: Deploy
**Status:** Pending (after domain ready + all content)

**Steps:**
1. Wait for domain registration to complete
2. Run `terraform apply` in `terraform/`
3. Sync Christmas card: `aws s3 sync frontend/ s3://merrychristmas-ninja-site/`
4. Sync mom's gift: `aws s3 sync ~/code/momsGift2025/frontend/ s3://merrychristmas-ninja-site/momsgift2025/`
5. Test both URLs
6. Invalidate CloudFront cache if needed

---

## Completed Tasks

### ✅ Task 1: Christmas Card Homepage (Dec 25, 2025)
**Deliverables:**
- `frontend/index.html` - Public Christmas card
- `frontend/css/styles.css` - Blue/silver theme
- `frontend/christmas-photo.jpeg` - Family photo
- `frontend/grinch-sleigh.png` - Animation asset

**Features:**
- Blue/silver winter theme
- Snowfall animation
- Grinch sleigh flying across
- Family photo in decorative frame
- Mobile-responsive
- Accessibility support

