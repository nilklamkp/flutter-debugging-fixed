# Week 3 — Flutter UI Debug Report

**Student ID:** 116710905046-4  
**Repository URL:**  
**AI assistance used?** Yes. I gave Claude the project and it wrote the corrected code and a draft of this report. How I verified the result: 

## Challenge 1 — Profile
**Visible problem(s):** Yellow background, off-centre title, tiny red avatar, right-aligned and uneven text, orange About Me box, pink/yellow button.  
**Widget/property changed:** Scaffold.backgroundColor, AppBar.centerTitle/colors, padding 20, Column.crossAxisAlignment center, CircleAvatar radius 40, TextStyle, SizedBox gaps, rounded About Me Container, button colors.  
**Reason the fix works:** Centre alignment and consistent spacing balance the layout; one indigo theme with dark text on light surfaces improves contrast.  
**Before screenshot:** `screenshots/challenge1_before.png`  
**After screenshot:** `screenshots/challenge1_after.png`

## Challenge 2 — Courses
**Visible problem(s):** Right-aligned small red heading, loose course items, one red icon, hard-coded gaps, unreadable button.  
**Widget/property changed:** Column.crossAxisAlignment start, heading TextStyle, padding 20, CourseCard (rounded Container) inside Expanded, icon color, button colors.  
**Reason the fix works:** Expanded gives the three cards equal width; a fixed height keeps them the same size; a shared widget keeps their style identical.  
**Before screenshot:** `screenshots/challenge2_before.png`  
**After screenshot:** `screenshots/challenge2_after.png`

## Challenge 3 — Schedule
**Visible problem(s):** Long course titles overflow the Row, uneven card colors, mixed icon colors, tiny text.  
**Widget/property changed:** ClassCard Container, Expanded around a Column of time and title, maxLines 2 with ellipsis, SingleChildScrollView, TextStyle, spacing.  
**Reason the fix works:** Expanded limits the text to the space left after the icon, so the title can wrap instead of overflowing.  
**Before screenshot:** `screenshots/challenge3_before.png`  
**After screenshot:** `screenshots/challenge3_after.png`  
**Narrow-screen evidence:** `screenshots/challenge3_narrow.png`

## Challenge 4 — Dashboard
**Visible problem(s):** Green background, off-centre title, tiny text, loose service items, one red icon, orange announcement, poor button contrast.  
**Widget/property changed:** Background, AppBar.centerTitle, TextStyle, padding, ServiceCard containers in a 2x2 layout of Expanded, icon size 30, announcement Container, button styles.  
**Reason the fix works:** Equal cards and one indigo palette make the screen look like one app; white on indigo is readable.  
**Before screenshot:** `screenshots/challenge4_before.png`  
**After screenshot:** `screenshots/challenge4_after.png`

## Reflection
1. Which error was hardest to recognize and why?
2. What did you learn about Row, Column, and Container?
3. What would you improve if you had another 30 minutes?
