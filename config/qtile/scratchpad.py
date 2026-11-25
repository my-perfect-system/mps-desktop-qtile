from libqtile.config import ScratchPad, DropDown
from globals import tm
import settings


class MpsScratchpad(object):
    def init_scratchpad(self):
        # Configuration
        height = 0.9
        y_pos = 0.05
        warp_pointer = False
        on_focus_lost_hide = True
        opacity = 1
        cfgPad = {
            "opacity": opacity,
            "on_focus_lost_hide": on_focus_lost_hide,
            "height": height,
            "y": y_pos,
            "warp_pointer": warp_pointer,
        }

        return (
            ScratchPad(
                "scratchpad",
                [
                    DropDown(dd["name"], dd["cmd"], **cfgPad)
                    for dd in settings.SCRATCHPAD_DROPDOWNS
                ],
            ),
        )
