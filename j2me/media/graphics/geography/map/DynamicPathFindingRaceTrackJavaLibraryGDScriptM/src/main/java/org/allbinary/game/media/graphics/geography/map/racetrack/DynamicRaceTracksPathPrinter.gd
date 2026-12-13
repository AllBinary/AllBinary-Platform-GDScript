# Generated Code Do Not Modify
# package org.allbinary.game.media.graphics.geography.map.racetrack
class_name DynamicRaceTracksPathPrinter
extends RaceTracksPathPrinter

const jinterfaces_DynamicRaceTracksPathPrinter = " "
const jclassname_DynamicRaceTracksPathPrinter = "org.allbinary.game.media.graphics.geography.map.racetrack.DynamicRaceTracksPathPrinter"
var logUtil = null

func jfields_DynamicRaceTracksPathPrinter():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_DynamicRaceTracksPathPrinter_0():
    super.jinit_RaceTracksPathPrinter_0()
    self.jfields_DynamicRaceTracksPathPrinter()
    return self

func printAllPaths_3(raceTrackGeographicMapInterfaceFactoryInterface, pathFindingInfo, size):
    while true:
        if true:
            var index = 0
            while (index < size):
                var geographicMapInterface = raceTrackGeographicMapInterfaceFactoryInterface.getTrackInstance_1(SmallIntegerSingletonFactory.getInstance_0().getAt_1(index))
                if JThrowable.any_pending and JThrowable.pending != null: break
                var list = PathGenerator.getInstance_0().createList_4(geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.getInstance_0(), pathFindingInfo, 10)
                if JThrowable.any_pending and JThrowable.pending != null: break
                System.out.println_1((J.jstrs("Track ") + J.jstr(index)))
                if JThrowable.any_pending and JThrowable.pending != null: break
                printPaths_1(list)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        var commonStrings = CommonStrings.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: return
        self.logUtil.put_4(commonStrings.EXCEPTION, self, commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

