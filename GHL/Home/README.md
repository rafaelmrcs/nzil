# NZIL homepage for GoHighLevel

## Install the update

Replace the old NZIL block with [NZIL Global Head v3.2](../Shared/head%20tracking.html) once at the top of **Sites → Websites → your website → Settings → Head tracking code**. This enables the early navy background and loads Geist. Keep analytics and consent scripts in place.

Both hero variants already use the hosted desktop and mobile WebP posters. Paste [1-vimeo-dnt.html](1-vimeo-dnt.html) into GHL for Vimeo Do Not Track. Use [Home setup](setup.html) only to change the image URLs.

## Full Home setup

1. In the GHL homepage builder, replace the old NZIL **Custom CSS** with [1.css](1.css). Copy the entire file without adding style tags. Appending it leaves the previous blue background rule active.
2. Replace the first **Custom HTML/Javascript** element with all of [0.html](0.html), including its script. Keep the section class `nzil-home-header`.
3. Replace the second **Custom HTML/Javascript** element with the hero HTML copied from Setup, including its script. Keep the section class `nzil-home-hero`.
4. Copy the campaigns HTML from Setup into the third block with class nzil-home-campaigns.
5. If you previously set the GHL page background to navy, return it to default or white. Remove any old NZIL V3.0 background snippet from page Header Tracking. Save and open Preview in a fresh private window.

Keep the [shared footer](../Shared/3-footer.html) in place. The optional [Vimeo Do Not Track version](1-vimeo-dnt.html) disables player analytics. If using it, replace its local poster path with the hosted URL.

## What to check

- The builder should show its usual background behind the four code placeholders. On the visitor page, the navy background should appear as soon as the head and page CSS arrive and stay the same when the intro starts.
- The four lines should keep the same typeface and spacing from the first frame. The phone intro uses 900ms of text and a 450ms curtain through 767px. At 768px and above, the timings are 1500ms and 680ms. Wheel scrolling works when it finishes.
- Scroll down and back up. The header rises and widens over the first 140 pixels. Once the film shrinks into place, the film and copy stay centered below the header for another 200–260 pixels of desktop scrolling. Then the heading, film and copy move up together. Adjust `--nzil-intro-hold` in [1.css](1.css) to change this distance independently of the animation.
- The homepage uses native scrolling. On desktops with a fine pointer, hover and at least a 1200 × 600 viewport, the film and introduction ease into position together. Touch screens use a 16∶9 player. Reduced motion skips the curtain and film transition.
- Test the campaign entrances and the footer. If an old version appears after saving, reload Preview with a fresh query parameter such as `&rev=551` after `?notrack=true`. The saved page source should contain `NZIL HOME HEADER v5.50` and `NZIL V5.48`.

## Test locally

Double-click [Preview.cmd](../Preview.cmd) or run `.\GHL\Preview.cmd` in the VS Code terminal from the project root. Keep the terminal open. Save edits and refresh your browser. Press Ctrl+C in that terminal to stop the server.

- [Normal preview](http://localhost:8766/) combines the snippets, models the GHL wrappers and serves the full Geist file locally. Restart the preview server after changing `preview.ps1`.
- [Delayed sections with head tracking](http://localhost:8766/?slow=1) waits 750 milliseconds before sending the first section and another 750 milliseconds before its script. Expect the same navy background throughout.
- [Slow start without head tracking](http://localhost:8766/?cold=1) omits the global font block and holds back scripts for 1.5 seconds. Expect navy, then the four lines in Geist. The rest of the page uses the fallback font in this test.
- Try an Incognito window, tap the intro twice, and check that it finishes normally. Escape and Tab can skip the intro. Reduced motion bypasses it.
- Test at 375 and 390 pixels wide. Check the footer link, Back to top, the menu and video controls. With a slow video connection the poster should remain visible until playback begins.

The preview serves the homepage, [Information](http://localhost:8766/resources), the [visa page](http://localhost:8766/visas/accredited-employer-work-visa) and the local font. The images and videos need internet access. External links still go to real sites. Check other internal links such as Terms of Engagement in GHL.

## Font files

The intro uses a 1.5 KB subset of [local Geist](../Shared/fonts/Geist-Variable.woff2) at weight 600, embedded in [1.css](1.css) as `NZIL Geist Intro`. It contains the characters in “ONE DECISION. A LIFETIME AHEAD.” Update the subset if the wording needs other characters. See the [font license](../Shared/fonts/LICENSE.txt).

The header waits for the intro face to decode before it starts the animation. If the browser blocks embedded fonts, the header tries the site's full Geist face. If neither face is ready within 400ms on phones or one second on larger screens, the intro uses Arial throughout so the lettering stays stable.

On GHL, the preload and site font declaration use the same [hosted copy of Geist](https://files.leadconnectorhq.com/file/6b260d560fa10ffa2cb8b290/geist-variable.woff2) for weights 100–900. If that URL changes, update both places in [head tracking.html](../Shared/head%20tracking.html) and the preview substitution in [preview.ps1](../preview.ps1).

HighLevel documents [font uploads](https://help.gohighlevel.com/support/solutions/articles/155000005918-using-custom-font-in-funnels-and-websites) and [where to place page and site tracking code](https://help.gohighlevel.com/support/solutions/articles/48000980311-add-tracking-code-to-funnels-and-websites).
