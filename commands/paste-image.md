Run `clip-image` to grab the current clipboard image, then read the resulting file into context.

Steps:
1. Run: `clip-image`
2. If it succeeds, read the image file it outputs (default: `/tmp/clipboard-image.png`) using the Read tool.
3. Briefly describe what you see in the image, then ask the user what they want to do with it.
4. If it fails, report the error message to the user.
