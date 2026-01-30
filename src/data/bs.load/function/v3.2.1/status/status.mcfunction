# ------------------------------------------------------------------------------------------------------------
# Copyright (c) 2026 Gunivers
#
# This file is part of the Bookshelf project (https://github.com/mcbookshelf/bookshelf).
#
# This source code is subject to the terms of the Mozilla Public License, v. 2.0.
# If a copy of the MPL was not distributed with this file, You can obtain one at http://mozilla.org/MPL/2.0/.
#
# Conditions:
# - You may use this file in compliance with the MPL v2.0
# - Any modifications must be documented and disclosed under the same license
#
# For more details, refer to the MPL v2.0.
# ------------------------------------------------------------------------------------------------------------

# Return early to ensure code runs only on the latest available version
execute unless score $bs.load.major load.status matches 3 run return 0
execute unless score $bs.load.minor load.status matches 2 run return 0
execute unless score $bs.load.patch load.status matches 1 run return 0

execute unless function #bs.load:process/validate run return fail

data modify storage bs:ctx _ set value []
data modify storage bs:ctx _ append from storage bs:data load.modules[{enabled:1b}]
data modify storage bs:data load.status set value []
function bs.load:v3.2.1/status/module

tellraw @a "\n✔ BOOKSHELF\n • Modules Loaded Successfully\n"
tellraw @a "◇ Loaded Modules: \n • nbt bs:data load.status[]"
return 1
