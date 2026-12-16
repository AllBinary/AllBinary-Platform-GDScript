# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name MultiGeographicMapBehavior
extends JObject

const jinterfaces_MultiGeographicMapBehavior = " "
const jclassname_MultiGeographicMapBehavior = "org.allbinary.media.graphics.geography.map.MultiGeographicMapBehavior"

func jfields_MultiGeographicMapBehavior():
    return self

func jinit_MultiGeographicMapBehavior_0():
    super.jinit_JObject_0()
    self.jfields_MultiGeographicMapBehavior()
    return self

func getCellTypeAt_3(geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition):
    var size = J.jlen(geographicMapInterfaceArray)
    var cellType = GeographicMapCellType.jget_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
    if true:
        var index = size
        var jfor0 = true
        while true:
            if jfor0:
                jfor0 = false
            else:
                pass
            index = J.jint(index - 1)
            var jtemp1 = index
            if not ((jtemp1 >= 0)): break
            cellType = geographicMapInterfaceArray[index].getCellTypeAt_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            geographicMapCellTypeArray[index] = cellType
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellTypeArray

