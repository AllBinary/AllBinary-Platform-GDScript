# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellHistoryProgress
extends GeographicMapCellHistoryProgressBase

const jinterfaces_GeographicMapCellHistoryProgress = " "
const jclassname_GeographicMapCellHistoryProgress = "org.allbinary.media.graphics.geography.map.GeographicMapCellHistoryProgress"
var totalVisitedArray = null
var geographicMapCellHistoryArray = null

func jfields_GeographicMapCellHistoryProgress():
    self.totalVisitedArray = NullUtil.getInstance_0().NULL_INT_ARRAY
    self.geographicMapCellHistoryArray = GeographicMapCellHistory.NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
    return self

func jinit_GeographicMapCellHistoryProgress_1(geographicMapCellHistoryArray):
    super.jinit_GeographicMapCellHistoryProgressBase_0()
    self.jfields_GeographicMapCellHistoryProgress()
    self.geographicMapCellHistoryArray = geographicMapCellHistoryArray
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_0():
    self.totalVisitedArray = J.jnewarray(J.jlen(self.geographicMapCellHistoryArray), 0)

func isAnyProgress_0():
    var isProgressing = false
    var size = J.jlen(self.geographicMapCellHistoryArray)
    var currentTotalVisited = 0
    var totalVisited = 0
    if true:
        var index = 0
        while (index < size):
            totalVisited = self.geographicMapCellHistoryArray[index].getTotalVisited_0()
            if JThrowable.any_pending and JThrowable.pending != null: return false
            currentTotalVisited = self.totalVisitedArray[index]
            if (currentTotalVisited < totalVisited):
                isProgressing = true
                self.totalVisitedArray[index] = totalVisited
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return isProgressing

