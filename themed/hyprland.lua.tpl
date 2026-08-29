-- Omarchy Beach — Hyprland Theme-Template (für verteilte Installationen).
-- identisch zu hyprland.lua, aber mit {{ }}-Platzhaltern, damit es nach
-- `omarchy theme install` (das .lua aus Fremd-Repos verwirft) überlebt:
-- Omarchy rendert themed/*.tpl bei jedem Theme-Wechsel aus colors.toml.
-- (Rendering des theme-eigenen themed/-Ordners benötigt Omarchy >= 4.0.1;
-- auf 4.0.0 greift für selbstgeschriebene Themes ohnehin hyprland.lua.)

-- Platzhalter exakt wie im offiziellen Default-Template (hypr_gradient liefert
-- bei Beach den schlichten Wert #5b86a2 / rgba(595959aa)).
local active_border_color = {{ hypr_gradient hyprland_active_border accent }}
local inactive_border_color = {{ hypr_gradient hyprland_inactive_border rgba(595959aa) }}

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})

-- ── Frosted Glass (Pur-Frost) — Details siehe hyprland.lua ─────────────────
hl.config({
  decoration = {
    blur = {
      new_optimizations = false,
    },
  },
})

if hl.plugin and hl.plugin.hyprglass then
  local hg = hl.plugin.hyprglass

  hl.config({
    plugin = {
      hyprglass = {
        default_theme = "dark",
        default_preset = "beachglass",
        layers = {
          enabled = 1,
          namespaces = "omarchy-bar,omarchy-keyboard-panel,omarchy-menu,omarchy-notifications,omarchy-osd,omarchy-clipboard,omarchy-emojis",
          namespace_presets = "omarchy-bar:beachglass,omarchy-keyboard-panel:beachglass,omarchy-menu:beachglass,omarchy-notifications:beachglass,omarchy-osd:beachglass,omarchy-clipboard:beachglass,omarchy-emojis:beachglass",
          namespace_mask_thresholds = "omarchy-bar=0.1,omarchy-keyboard-panel=0.1,omarchy-menu=0.33,omarchy-notifications=0.1,omarchy-osd=0.1,omarchy-clipboard=0.1,omarchy-emojis=0.1",
        },
      },
    },
  })

  hg.preset("beachglass", {
    blur_strength = 2.5,
    blur_iterations = 3,
    refraction_strength = 0.0,
    lens_distortion = 0.0,
    chromatic_aberration = 0.0,
    fresnel_strength = 0.25,
    specular_strength = 0.3,
    glass_opacity = 1.0,
    edge_thickness = 0.03,
    tint_color = 0x01062126,
    adaptive_dim = 0.25,
  })
end
