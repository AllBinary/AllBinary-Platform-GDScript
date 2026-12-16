# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
class_name GeographicMapCellHistory
extends JObject

const jinterfaces_GeographicMapCellHistory = " UpdateMyFontInterface "
const jclassname_GeographicMapCellHistory = "org.allbinary.media.graphics.geography.map.GeographicMapCellHistory"
var logUtil = null
var booleanFactory_pGeographicMapCellHistory = null
var list_pGeographicMapCellHistory = null
var visitedList_pGeographicMapCellHistory = null
var MISSED_INFO_pGeographicMapCellHistory = "Missed"
var animation_pGeographicMapCellHistory = null
var myFontProcessor_pGeographicMapCellHistory = null
var totalVisited_pGeographicMapCellHistory = 0
var halfWidth_pGeographicMapCellHistory = 0
var fontHeight_pGeographicMapCellHistory = 0
var RED_pGeographicMapCellHistory = 0
static var NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = null
static func jget_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY():
    jclinit_GeographicMapCellHistory()
    return NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY
static func jset_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY(value):
    jclinit_GeographicMapCellHistory()
    NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = value
    return value

static var jclinitstate_GeographicMapCellHistory = false
static func jclinit_GeographicMapCellHistory():
    if jclinitstate_GeographicMapCellHistory:
        return
    jclinitstate_GeographicMapCellHistory = true
    NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY = J.jnewarray(0, null)

func jfields_GeographicMapCellHistory():
    self.logUtil = LogUtil.getInstance_0()
    self.booleanFactory_pGeographicMapCellHistory = BooleanFactory.getInstance_0()
    self.animation_pGeographicMapCellHistory = TextAnimation.new().jinit_TextAnimation_2(self.MISSED_INFO_pGeographicMapCellHistory, AnimationBehavior.getInstance_0())
    self.myFontProcessor_pGeographicMapCellHistory = UpdateMyFontProcessor.new().jinit_UpdateMyFontProcessor_1(self)
    self.RED_pGeographicMapCellHistory = J.d_intValue_0(BasicColorFactory.getInstance_0().RED)
    return self

func jinit_GeographicMapCellHistory_0():
    jclinit_GeographicMapCellHistory()
    super.jinit_JObject_0()
    self.jfields_GeographicMapCellHistory()
    self.list_pGeographicMapCellHistory = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.visitedList_pGeographicMapCellHistory = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func updateMeasurement_1(graphics):
    var font = graphics.getFont_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.fontHeight_pGeographicMapCellHistory = font.getHeight_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.myFontProcessor_pGeographicMapCellHistory = MyFontProcessor.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTotalVisited_0():
    return self.totalVisited_pGeographicMapCellHistory

func getTotalNotVisited_0():
    return (((int(getSize_0() - self.totalVisited_pGeographicMapCellHistory) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)

func getSize_0():
    return self.list_pGeographicMapCellHistory.size_0()

func trackAll_1(list):
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.list_pGeographicMapCellHistory.ensureCapacity_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.visitedList_pGeographicMapCellHistory.ensureCapacity_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var geographicMapCellPosition = null
    if true:
        var index = 0
        while (index < size):
            geographicMapCellPosition = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            track_1(geographicMapCellPosition)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func track_1(geographicMapCellPosition):
    if (not self.list_pGeographicMapCellHistory.contains_1(geographicMapCellPosition)):
        self.list_pGeographicMapCellHistory.add_1(geographicMapCellPosition)
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.visitedList_pGeographicMapCellHistory.add_1(self.booleanFactory_pGeographicMapCellHistory.FALSE)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getTracked_0():
    return self.list_pGeographicMapCellHistory

func getVisited_0():
    return self.visitedList_pGeographicMapCellHistory

func getAfterIfNotLast_1(geographicMapCellPosition):
    var localList = self.list_pGeographicMapCellHistory
    var index = localList.indexOf_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (localList.size_0() > (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return localList.get_1((((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return geographicMapCellPosition

func getFirstUnvisited_0():
    var localList = self.list_pGeographicMapCellHistory
    var localVisitedList = self.visitedList_pGeographicMapCellHistory
    var size = localVisitedList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var value = null
    if true:
        var index = 0
        while (index < size):
            value = self.visitedList_pGeographicMapCellHistory.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if J.jsame(value, self.booleanFactory_pGeographicMapCellHistory.FALSE):
                return localList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return localList.get_1(0)

func getFirstUnvisitedIndex_0():
    var localVisitedList = self.visitedList_pGeographicMapCellHistory
    var size = localVisitedList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var value = null
    if true:
        var index = 0
        while (index < size):
            value = self.visitedList_pGeographicMapCellHistory.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return 0
            if J.jsame(value, self.booleanFactory_pGeographicMapCellHistory.FALSE):
                return index
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return 0

func getInPathButNotTracked_1(pathList):
    var inPathButNotTrackedList = BasicArrayListD.new().jinit_BasicArrayListD_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var localList = self.list_pGeographicMapCellHistory
    var size = pathList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var geographicMapCellPosition = null
    if true:
        var index = 0
        while (index < size):
            geographicMapCellPosition = pathList.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if (not localList.contains_1(geographicMapCellPosition)):
                inPathButNotTrackedList.add_1(geographicMapCellPosition)
                if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return inPathButNotTrackedList

func isVisited_1(geographicMapCellPosition):
    var index = self.list_pGeographicMapCellHistory.indexOf_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if (index != J.jint(-1)):
        var value = self.visitedList_pGeographicMapCellHistory.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if J.jsame(value, self.booleanFactory_pGeographicMapCellHistory.TRUE):
            return true
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func visit_1(geographicMapCellPosition):
    var index = self.list_pGeographicMapCellHistory.indexOf_1(geographicMapCellPosition)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var value = null
    if (index != J.jint(-1)):
        value = self.visitedList_pGeographicMapCellHistory.get_1(index)
        if JThrowable.any_pending and JThrowable.pending != null: return false
        var TRUE = self.booleanFactory_pGeographicMapCellHistory.TRUE
        if not J.jsame(value, TRUE):
            self.visitedList_pGeographicMapCellHistory.set_2(index, TRUE)
            if JThrowable.any_pending and JThrowable.pending != null: return false
            self.totalVisited_pGeographicMapCellHistory = J.jint(self.totalVisited_pGeographicMapCellHistory + 1)
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func isAllVisited_0():
    if (self.totalVisited_pGeographicMapCellHistory == (((int(getSize_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isAllVisited2_0():
    if (self.totalVisited_pGeographicMapCellHistory == getSize_0()):
        return true
    else:
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func isPortionVisited_1(basicDecimal):
    var size = getSize_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var numberRequired = J.jdiv((J.jint(size << (basicDecimal.getScaledFactor_0() & 31))), J.jd2i(basicDecimal.getUnscaled_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var numberNotVisited = (((int((((int(getSize_0() - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) - self.totalVisited_pGeographicMapCellHistory) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((((int(size - numberNotVisited) + 0x80000000) & 0xFFFFFFFF) - 0x80000000) > numberRequired):
        return true
    else:
        return false

func reset_0():
    var localVisitedList = self.visitedList_pGeographicMapCellHistory
    var localFalseBoolean = self.booleanFactory_pGeographicMapCellHistory.FALSE
    var size = localVisitedList.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = (((int(size - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        while (index >= 0):
            localVisitedList.set_2(index, localFalseBoolean)
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index - 1)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalVisited_pGeographicMapCellHistory = 0

func paintNotVisitedRelativeToPoint_3(graphics, tiledLayer, point):
    var x = (((int(point.getX_0() - tiledLayer.getXP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = (((int(point.getY_0() - tiledLayer.getYP_0()) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (self.halfWidth_pGeographicMapCellHistory == 0):
        self.halfWidth_pGeographicMapCellHistory = ((graphics.getFont_0().stringWidth_1(self.MISSED_INFO_pGeographicMapCellHistory) >> (1 & 31)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    var height = (((int(2 * self.fontHeight_pGeographicMapCellHistory) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    self.animation_pGeographicMapCellHistory.paintXY_3(graphics, (((int(x + self.halfWidth_pGeographicMapCellHistory) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + (height)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintNotVisited_2(graphics, geographicMapInterface):
    while true:
        self.myFontProcessor_pGeographicMapCellHistory.process_1(graphics)
        if JThrowable.any_pending and JThrowable.pending != null: break
        graphics.setColor_1(self.RED_pGeographicMapCellHistory)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var localVisitedList = self.visitedList_pGeographicMapCellHistory
        var size = localVisitedList.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var geographicMapCellPosition = null
        var isCellVisitedBoolean = null
        if true:
            var index = size
            var jfor5 = true
            while true:
                if jfor5:
                    jfor5 = false
                else:
                    pass
                index = J.jint(index - 1)
                var jtemp3 = index
                if not ((jtemp3 >= 0)): break
                geographicMapCellPosition = self.list_pGeographicMapCellHistory.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                isCellVisitedBoolean = localVisitedList.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (not J.d_booleanValue_0(isCellVisitedBoolean)):
                    paintNotVisitedRelativeToPoint_3(graphics, geographicMapInterface.getAllBinaryTiledLayer_0(), geographicMapCellPosition.getPoint_0())
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, "paintNotVisited", e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_0():
    self.list_pGeographicMapCellHistory.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.visitedList_pGeographicMapCellHistory.clear_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalVisited_pGeographicMapCellHistory = 0

