# Generated Code Do Not Modify
# package org.allbinary.game.layer.hud
class_name LapInfo
extends JObject

const jinterfaces_LapInfo = " "
const jclassname_LapInfo = "org.allbinary.game.layer.hud.LapInfo"
var numberOfLaps = 0
var totalLaps = 0
static var NULL_LAP_INFO = null
static func jget_NULL_LAP_INFO():
    jclinit_LapInfo()
    return NULL_LAP_INFO
static func jset_NULL_LAP_INFO(value):
    jclinit_LapInfo()
    NULL_LAP_INFO = value
    return value

static var jclinitstate_LapInfo = false
static func jclinit_LapInfo():
    if jclinitstate_LapInfo:
        return
    jclinitstate_LapInfo = true
    NULL_LAP_INFO = LapInfo.new().jinit_LapInfo_1((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func jfields_LapInfo():
    return self

func jinit_LapInfo_1(totalLaps):
    jclinit_LapInfo()
    super.jinit_JObject_0()
    self.jfields_LapInfo()
    self.totalLaps = totalLaps
    self.numberOfLaps = 1
    return self

func add_0():
    self.numberOfLaps = J.jint(self.numberOfLaps + 1)

func getCurrentLap_0():
    return self.numberOfLaps

func getTotalLaps_0():
    return self.totalLaps

func isDone_0():
    if (self.numberOfLaps >= self.totalLaps):
        return true
    return false

func toString_0():
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1("isDone: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendboolean_1(isDone_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" CurrentLap: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getCurrentLap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Total Laps: ")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.appendint_1(getTotalLaps_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

