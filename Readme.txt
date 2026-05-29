================================================================================
  wincolor - Windows Selection Color Changer
  Developed by exeintel 
================================================================================

  DESCRIPTION
  ===========
  wincolor is a command-line utility that changes the Windows selection
  highlight color by modifying registry values under:
    HKEY_CURRENT_USER\Control Panel\Colors

  The utility modifies two registry keys:
    - Hilight          - Background color of selected items
    - HotTrackingColor - Text/hover highlight color for selected items

  Changes take effect after restarting Explorer.exe (option 18) or
  logging off / restarting the system.


  SYSTEM REQUIREMENTS
  ===================
  - Windows 7 / 8 / 10 / 11
  - Administrator privileges (required to write to registry)
  - PowerShell 5.0+ (only required for option 16 - Color Picker dialog)


  INSTALLATION
  ============
  1. Copy wincolor.cmd to any location (e.g., C:\Tools\)
  2. Run as Administrator (right-click -> Run as administrator)


  USAGE
  =====
  Run the script and select an action from the menu (0-20):

    0  - Restart PC (6 second shutdown timer)
    1  - Exit program
    2-15 - Preset colors (default, red, blue, yellow, green, etc.)
    16 - Custom color via system palette dialog (PowerShell required)
    17 - Manual RGB color configuration (enter R, G, B values 0-255)
    18 - Restart Explorer.exe to apply color changes
    19 - Change console text colors (cosmetic, does not affect system)
    20 - Show registry path and key information


  PRESET COLORS REFERENCE
  =======================

  Option  Name           RGB Value    Hex Code
  ------  -------------  -----------  --------
    2     Default        0 120 215    #0078D7
    3     Red            255 0 0      #FF0000
    4     Blue           0 0 255      #0000FF
    5     Yellow         255 255 0    #FFFF00
    6     Green          0 255 0      #00FF00
    7     Pink           255 0 255    #FF00FF
    8     Gray           128 128 128  #808080
    9     Black          0 0 0        #000000
   10     White          255 255 255  #FFFFFF
   11     Light Green    144 238 144  #90EE90
   12     Light Gray     192 192 192  #C0C0C0
   13     Orange         255 165 0    #FFA500
   14     Purple         128 0 128    #800080
   15     Crimson        128 0 0      #800000


  TECHNICAL DETAILS
  =================

  Registry path:
    HKEY_CURRENT_USER\Control Panel\Colors

  Registry keys:
    Hilight          REG_SZ  "R G B"   (e.g., "0 120 215")
    HotTrackingColor REG_SZ  "R G B"   (e.g., "0 102 204")

  Color format:
    Values are stored as space-separated decimal RGB triplets.
    Each channel ranges from 0 to 255.
    Example: "255 128 0" = orange

  Application:
    Changes are read by Explorer.exe at startup.
    Modifying Windows visual style may override these values.
    Some Windows themes may ignore manual color settings.


  TROUBLESHOOTING
  ===============

  Problem: Colors don't change after selecting an option.
  Solution:
    1. Select option 18 to restart Explorer.exe, OR
    2. Log off and log back in, OR
    3. Restart the PC

  Problem: "Run as administrator" error.
  Solution: Right-click wincolor.cmd and select
            "Run as administrator".

  Problem: Color picker dialog (option 16) does not open.
  Solution:
    - Ensure PowerShell is available (powershell -Command "Get-Host")
    - The script automatically falls back to manual RGB entry

  Problem: After a Windows update, colors reset to default.
  Solution: Simply re-run wincolor and select your preferred color.


  NOTES
  =====
  - This tool modifies HKEY_CURRENT_USER only; it does not affect
    other user accounts on the same system.
  - Changes are reversible using option 2 (default color).
  - The original author is not responsible for any system damage.
  - Tested on Windows 10 and Windows 11.
