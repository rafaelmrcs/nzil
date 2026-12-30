# NZIL pages for GoHighLevel

[Home preview](http://localhost:8766/) · [Accredited Employer Work Visa preview](http://localhost:8766/visas/accredited-employer-work-visa)

Open `Preview.cmd` for Home or `Nonhome\Preview.cmd` for the visa page. Both use the same local server. Open [Information](http://localhost:8766/resources) on that server to test the resource library. Refresh after editing.

## Site settings

Place [NZIL Global Head v3.2](Shared/head%20tracking.html) once at the top of **Settings → Head tracking code**. Replace the previous NZIL block and keep analytics and consent scripts in place. The preview serves [Geist](Shared/fonts/Geist-Variable.woff2) from disk. GHL uses the matching hosted file.

## Fix the white flash on an existing site

Use the site head above with the following page updates. The head lets each page show its own navy background while GHL loads the first section.

- **Home** with header v5.50 needs only the opening block of [Home/1.css](Home/1.css). Replace everything in the NZIL stylesheet before the `NZIL HOMEPAGE` comment. Keep the Home HTML as it is.
- **Every other page** uses [the v2.9 entrance HTML](Nonhome/0-animation.html) in section 00. Update the shared section once if it is linked across pages. For pages still using inline Custom CSS, replace only section `00 — GLOBAL ANIMATION / EXTERNAL WRAPPER` from [Nonhome/1.css](Nonhome/1.css). Stop before `01 — GLOBAL STICKY HEADER`. Keep the page's own section 02 HTML and CSS, header and footer.

Try [Home with delayed sections](http://localhost:8766/?slow=1) and [the visa page with delayed sections](http://localhost:8766/visas/accredited-employer-work-visa?slow=1). The navy background should continue into the animation. If the script never starts, the background clears after four seconds on Home or three seconds elsewhere. A browser can still show a blank tab before it receives the page styles.

## Every page except Home

### Employer Services

Use [employer-services.html](Nonhome/Pages/employer-services.html) in section 02 with class `nzil-employer-page`. Paste [employer-services.css](Nonhome/Pages/employer-services.css) for the complete NZIL CSS or replace just section 02 if the shared styles are installed. The [Employer Services preview](http://localhost:8766/employer-services) uses the temporary brand film. Preparation and FAQ remain disabled in the HTML.

The three employer service detail pages use [employer-services-pages.css](Nonhome/Pages/employer-services-pages.css). Upload it once and add `<link rel="stylesheet" href="YOUR_PUBLIC_CSS_URL">` to each detail page's Header Tracking. Use section 00 v2.9 and the section 02 class `nzil-employer-detail-page`. The Job Check service uses [job-check-and-labour-market-testing-support.html](Nonhome/Pages/job-check-and-labour-market-testing-support.html). The separate Job Check webinar uses webinar.css.

### Visa Directory

Use [visa-directory.html](Nonhome/Pages/visa-directory.html) in section 02 with class `nzil-visa-page`. Use [visa-directory.css](Nonhome/Pages/visa-directory.css) for the full NZIL Custom CSS, or copy just section 02 if the shared styles are already installed. The [directory preview](http://localhost:8766/visas) uses the supplied preview films and unset destinations.

### Information

Keep the entrance, header and footer shown below. Use [information.html](Nonhome/Pages/information.html) for section 02 with the GHL section class `nzil-resources-page`. Paste [information.css](Nonhome/Pages/information.css) as the complete NZIL Custom CSS for Information. If shared styles are already installed, replace just section 02 between the 02 and 03 markers. Keep sections 00, 01 and 03 in both stylesheets in sync when editing shared styles.

The hero recording is temporary. The supplied guide and webinar links remain available while the video URLs and playlist ID are empty.

### Accredited Employer Work Visa

For the Accredited Employer Work Visa detail page, upload [Nonhome/1.css](Nonhome/1.css) to Media Storage. In that page's **Header Tracking**, add `<link rel="stylesheet" href="YOUR_PUBLIC_CSS_URL">` using the uploaded file's public URL. Use [section 00 v2.9](Nonhome/0-animation.html) and keep the existing visa HTML. Remove the duplicate NZIL rules from page Custom CSS and keep unrelated styles. Verify the published page before applying the same setup to other visa details.

Use one Custom HTML/Javascript element per section. Copy the complete file, including its script. Set each class on the GHL **section** without a leading dot.

| Order | HTML and JavaScript | Section class |
| --- | --- | --- |
| 00 | [Shooting-star entrance](Nonhome/0-animation.html) | `nzil-global-animation` |
| 01 | [Fixed header](Nonhome/1-header.html) | `nzil-global-header` |
| 02 | [Accredited Employer Work Visa](Nonhome/Pages/accredited-employer-work-visa.html) | `nzil-visa-detail-page` |
| 03 | [Shared footer](Shared/3-footer.html) | `nzil-global-footer` |

For another non-home page, reuse 00, 01 and 03. Replace 02 with that page's content and section class. Keep its styles scoped to its own content root. Use `data-nzil-reveal` on elements that should fade in as the curtain slides away.

The supplied visa copy is for design review. The video and poster are marked as temporary in the source. Confirm the visa details and replace those media assets with the approved versions before publishing.

## Home

Use [Home/1.css](Home/1.css) with the sections below. Home keeps its four-line intro, floating header and scroll-linked film. See the [homepage notes](Home/README.md) for timing and testing.

| Order | HTML and JavaScript | Section class |
| --- | --- | --- |
| 00 | [Intro and header](Home/0.html) | `nzil-home-header` |
| 01 | [Film and introduction](Home/1.html) | `nzil-home-hero` |
| 02 | [Campaigns](Home/2.html) | `nzil-home-campaigns` |
| 03 | [Shared footer](Shared/3-footer.html) | `nzil-global-footer` |

Both page stylesheets include the same footer rules so each can be pasted in one step. Keep the blocks marked `NZIL GLOBAL FOOTER` in sync when changing footer styles.
