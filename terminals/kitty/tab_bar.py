# Custom Kitty tab bar (2026-12-18): each tab label in its own colour, and the
# rest of the bar filled with the active tab's colour, so the whole strip at the
# top of the window shows which session this is (like iTerm2's tab colour).
from kitty.tab_bar import as_rgb, draw_title

_active_bg = None


def draw_tab(draw_data, screen, tab, before, max_tab_length, index, is_last, extra_data):
    global _active_bg
    if tab.is_active:
        _active_bg = as_rgb(draw_data.tab_bg(tab))
    screen.draw(' ')
    draw_title(draw_data, screen, tab, index, max_tab_length)
    screen.draw(' ')
    end = screen.cursor.x
    if is_last:
        if _active_bg is not None:
            screen.cursor.bg = _active_bg
        remaining = screen.columns - screen.cursor.x
        if remaining > 0:
            screen.draw(' ' * remaining)
    else:
        screen.cursor.bg = as_rgb(int(draw_data.default_bg))
        screen.draw(' ')
    return end
