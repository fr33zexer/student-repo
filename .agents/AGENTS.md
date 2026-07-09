# Global UI/UX Design System Rules

This file documents the unified visual design language (Warm Layered Soft Minimalism) for the Student Creative Hub. All UI/UX changes, views, assets, stylesheets, and custom components must adhere to these specifications.

---

## 1. Visual Style: Warm Layered Soft Minimalism
- **Overall Feel:** Premium creative workspace (Scandinavian interior, warm natural light, Apple + Notion + Behance aesthetic).
- **Layouts:** Large whitespace, spacious layouts, comfortable padding and margins.
- **Borders over Shadows:** Reduce shadow intensity and rely on delicate warm borders.
- **Rounded Corners:** Consistent and distinct rounded corners across all components.
- **Transitions:** Smooth hover, fade, and minor scale transitions. No flashy animations.

---

## 2. Layered Warm Color Palette

- **Application Background:** `#F6F2EC` (Warm Beige)
- **Section Background:** `#F8F5F1` (Off-White Warm)
- **Primary Card:** `#FCFAF8` (Premium Paper)
- **Secondary Card:** `#F7F2ED` (Slightly Darker Warm)
- **Hover Card State:** `#F3EEE8`
- **Project Cards:** `#F8F3EE` (Premium Portfolio Paper)
- **Modal Background:** `#FFFDFC`
- **Sidebar Background:** `#F8F4EF`
- **Sidebar Active Menu:**
  - **Background:** `#E8E1D8`
  - **Text:** `#2E2E2E`
  - **Icon:** Sage Green
- **Sidebar Hover State:** `#F1ECE6`
- **Primary Accent:** `#5C7C6F` (Sage Green, slightly desaturated)
- **Secondary Accent:** `#C48A5A` (Warm Terracotta)
- **Neutral Border/Divider:** `rgba(216, 207, 196, 0.45)` (Soft warm neutral)
- **Text (Primary):** `#2E2E2E`
- **Text (Secondary):** `#6B6B6B`

*Constraint: Never use pure white (#FFFFFF) as the dominant card color. Never use harsh gray borders.*

---

## 3. Shadows & Borders

- **All Cards & Panels Border:** `1px solid rgba(216, 207, 196, 0.45)`
- **Subtle Shadows:** `0 4px 14px rgba(0, 0, 0, 0.04)`

---

## 4. Border Radius (Rounding Scale)

- **Cards:** `20px`
- **Buttons:** `12px`
- **Inputs:** `12px`
- **Modals:** `24px`
- **Images:** `16px`

---

## 5. Typography

- **Heading Font:** Poppins (SemiBold)
- **Body Font:** Inter (Regular)
- **Line Heights:** Generous line heights (minimum `1.4` to `1.6`) to prevent text overcrowding.

---

## 6. Component & Page Guidelines

### Dashboard Hierarchy
- **Dashboard widgets:** Neutral warm card.
- **Project cards:** Slightly warmer (`#F8F3EE`), premium paper feel. Allow thumbnails to dominate.
- **Statistics:** Clean minimal card.
- **Quick Actions:** Light accent background.

### Portfolio Page
- Resembles a premium personal design magazine.
- Clean header, plenty of whitespace.
- **Certificates:** Feel like printed paper documents placed on a desk.
- **Achievements:** Resemble collectible badges rather than dashboard widgets.

### Sidebar & Header
- Sidebar background is `#F8F4EF` to blend into the layout.
- Headers should match the surrounding background color rather than stark white.

### Buttons
- **Primary:** Filled Sage Green (`#5C7C6F`, desaturated) with white text.
- **Secondary:** Warm white background (`#FCFAF8`) with a border only (`rgba(216, 207, 196, 0.45)`).
- **Hover:** Subtle opacity/scale transitions, no dramatic color shifts.

### Tables & Forms
- **Tables:** Placed inside a rounded container (`20px` radius) with alternate subtle backgrounds, minimal borders, and search/filters positioned above.
- **Forms:** Large inputs (`12px` radius), clear labels, warm helper text, and soft validation colors.

---

## 7. Spacing System
Adopt a strict 8-point spacing system to maintain vertical rhythm:
- **Spacing Scale:** `4px`, `8px`, `16px`, `24px`, `32px`, `48px`, `64px`, `80px`, `96px`
- Avoid arbitrary spacing values. Vertical rhythm should feel spacious and breathable.

---

## 8. Layout Grid
- **Desktop:** Maximum Content Width is `1280px`. Recommended Reading Width is `760–820px`. Horizontal padding is `32px`, vertical section gap is `64px`, and card gap is `24px`.
- **Tablet:** Horizontal padding is `24px`.
- **Mobile:** Horizontal padding is `20px`.
- *Constraint: Never allow content to stretch edge-to-edge. Maintain generous whitespace.*

---

## 9. Image & Media Rules
- **Aspect Ratio:** `16:9` for project thumbnails.
- **Object Fit:** `cover`.
- **Border Radius:** `16px`.
- **Lazy Loading:** Enabled.
- Images should feel clean, premium, and free from distortion.

---

## 10. Empty States
Empty states must include:
- An illustration or outline icon.
- A clear title (e.g., "No Projects Yet").
- A short explanation.
- One primary call-to-action button (e.g., "[ Upload Project ]").
- *Goal: Encourage action instead of feeling unfinished.*

---

## 11. Loading Experience
- Use **Skeleton Loaders** matching the final page structure instead of generic spinners.
- Keep the loading experience smooth, unobtrusive, and structure-preserving.

---

## 12. Iconography
- **Family:** Lucide Icons (or consistent equivalents).
- **Style:** Outline, rounded corners.
- **Stroke Width:** Approximately `1.75`.
- Never mix different icon families/styles. Avoid colorful/filled icons.

---

## 13. Motion System
Subtle, intentional easing transitions:
- **Hover / Button Transition:** `150ms`
- **Card Hover Scale:** `Scale 1.01–1.02`
- **Modal Animation:** `200ms`
- **Page Transition:** `250ms`
- **Easing:** `ease-out`
- Avoid bouncing, exaggerated scaling, or flashy animations.

---

## 14. Accessibility
- Maintain sufficient color contrast ratios.
- Implement visible keyboard focus states.
- Ensure large clickable areas and clear form labels.
- Do not rely solely on color to communicate information.

---

## 15. Component Consistency
- Reuse existing tokens. Never introduce new border radius values, shadow styles, spacing scales, or color palettes.
- Visual consistency has higher priority than novelty.

---

## 16. Design Principles
1. **Content First:** The student's work is the focal point. The UI quietly frames the content.
2. **Calm Experience:** Reduce visual noise, prioritize whitespace, design for long sessions.
3. **Consistency:** Avoid visual fragmentation by reusing tokens and layout patterns.
4. **Simplicity:** Eliminate unnecessary decorative items; every element must have a purpose.
5. **Warm Professionalism:** Welcoming, elegant, and timeless. Premium workspace feel.
6. **Portfolio First:** Creative work receives stronger emphasis than system controls.

---

---

## 17. Design Tokens
Never reference raw color values directly inside components. Always use semantic design tokens.
- **Backgrounds:**
  - `--bg-app`: `#F6F2EC`
  - `--bg-section`: `#F8F5F1`
- **Surfaces:**
  - `--surface-primary`: `#FCFAF8`
  - `--surface-secondary`: `#F7F2ED`
  - `--surface-project`: `#F8F3EE`
  - `--surface-modal`: `#FFFDFC`
  - `--surface-hover`: `#F3EEE8`
- **Text:**
  - `--text-primary`: `#2E2E2E`
  - `--text-secondary`: `#6B6B6B`
- **Colors:**
  - `--color-primary`: `#5C7C6F` (Sage Green)
  - `--color-secondary`: `#C48A5A` (Warm Terracotta)
- **Borders & Shadows:**
  - `--border-soft`: `rgba(216, 207, 196, 0.45)`
  - `--shadow-soft`: `0 4px 14px rgba(0, 0, 0, 0.04)`
- **Radius:**
  - `--radius-card`: `20px`
  - `--radius-button`: `12px`
  - `--radius-input`: `12px`

---

## 18. Component States
Every interactive component must define states (Default, Hover, Active, Focus, Disabled, Loading). Transitions between states should remain subtle and consistent. Focus states must always be visible for keyboard accessibility.

---

## 19. Responsive Behaviour
- **Desktop:** Persistent sidebar.
- **Tablet:** Collapsible sidebar.
- **Mobile:** Drawer navigation.
- Cards should stack naturally while preserving comfortable spacing. Never sacrifice readability for density.

---

## 20. Data Density
Apply the appropriate density based on the page purpose:
- **Portfolio Pages & Project Detail:** Very spacious.
- **Dashboard:** Balanced.
- **Forms:** Comfortable.
- **Tables:** Compact but readable.
- **Audit Logs:** Dense with excellent readability.

---

## 21. Brand Identity
The interface should communicate Creativity, Craftsmanship, Professionalism, Warmth, and Confidence. The UI is simply the frame; student portfolios are the product.

---

## 22. Visual Consistency Checklist
Before considering any page complete, verify:
- [ ] Uses existing design tokens
- [ ] Uses correct spacing scale
- [ ] Uses approved typography
- [ ] Uses approved radius values
- [ ] Uses approved shadows
- [ ] Uses consistent iconography
- [ ] Maintains accessibility
- [ ] Preserves responsive behaviour
- [ ] Keeps portfolio content as the primary focus

---

## Final Global Rule
Before producing any new page or component, evaluate if the design satisfies every rule in this Design System. Never sacrifice visual consistency for novelty. Every view must feel like a natural part of one cohesive product.


