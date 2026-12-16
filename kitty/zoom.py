# Zoom like GNOME terminals: change the font size and resize each kitty
# window so it keeps the same number of rows and columns.
#
# Usage in kitty.conf:
#   map ctrl+equal kitten zoom.py +2
#   map ctrl+minus kitten zoom.py -2
#   map ctrl+0     kitten zoom.py 0      (back to font_size from kitty.conf)

from kittens.tui.handler import result_handler
from kitty.fast_data_types import get_os_window_size


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    arg = args[1] if len(args) > 1 else "0"
    amt = float(arg)
    if amt == 0:
        op = None  # absolute size 0 = reset to the configured font_size
    else:
        op = "+" if amt > 0 else "-"
        amt = abs(amt)

    before = {}
    for os_window_id in list(boss.os_window_map):
        m = get_os_window_size(os_window_id)
        if m:
            before[os_window_id] = m

    boss.change_font_size(True, op, amt)

    for os_window_id, m0 in before.items():
        m1 = get_os_window_size(os_window_id)
        if not m1 or not m0["cell_width"] or not m0["cell_height"]:
            continue
        w = round(m0["width"] * m1["cell_width"] / m0["cell_width"])
        h = round(m0["height"] * m1["cell_height"] / m0["cell_height"])
        if (w, h) != (m1["width"], m1["height"]):
            boss.resize_os_window(os_window_id, w, h, "pixels")
