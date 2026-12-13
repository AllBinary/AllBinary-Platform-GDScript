# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map.racetrack
class_name RaceTracksPathPrinter
extends JObject

const jinterfaces_RaceTracksPathPrinter = " "
const jclassname_RaceTracksPathPrinter = "org.allbinary.media.graphics.geography.map.racetrack.RaceTracksPathPrinter"

func jfields_RaceTracksPathPrinter():
    return self

func jinit_RaceTracksPathPrinter_0():
    super.jinit_JObject_0()
    self.jfields_RaceTracksPathPrinter()
    return self

func printPath_1(list):
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            var anyType = list.get_1(index)
            if JThrowable.any_pending and JThrowable.pending != null: return
            PreLogUtil.put_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("pathList.add(cellPositionFactory.getInstance").append_1(J.d_toString_0(anyType)).append_1(");")), self, "printPath")
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

func printPaths_1(list):
    var size = list.size_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if true:
        var index = 0
        while (index < size):
            System.out.println_1(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(" Path ").appendint_1(index).append_1(CommonLabels.getInstance_0().COLON_SEP)))
            if JThrowable.any_pending and JThrowable.pending != null: return
            printPath_1(list.get_1(index))
            if JThrowable.any_pending and JThrowable.pending != null: return
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

