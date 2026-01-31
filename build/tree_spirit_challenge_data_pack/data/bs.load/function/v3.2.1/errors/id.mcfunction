execute unless score $bs.id.major load.status matches 3 run return 0
execute unless score $bs.id.minor load.status matches 2 run return 0
execute unless score $bs.id.patch load.status matches 1 run return 0
data modify storage bs:data load.errors append value {major: 1b, message: {text: "[bs.id]", hover_event: {action: "show_text", value: [{text: "[v", color: "#CCCCCC"}, {type: "nbt", storage: "bs:data", nbt: "load.modules[{module:'bs.id',enabled:1b}].version"}, {text: " ("}, {text: "\u2714 enabled", color: "#26BD26"}, {text: "), v"}, {type: "nbt", storage: "bs:data", nbt: "load.modules[{module:'bs.id',enabled:0b}].version", separator: ", v"}, {text: "]"}]}}}
execute if score #bs.id.major_versions load.status matches 2.. run return 0
data modify storage bs:data load.errors[-1].major set value 0b
function bs.load:v3.2.1/bundle/append {module: "bs.id"}
