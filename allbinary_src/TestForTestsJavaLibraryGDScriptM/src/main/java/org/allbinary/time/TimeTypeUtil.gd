# Generated Code Do Not Modify
# package org.allbinary.time
class_name TimeTypeUtil
extends JObject

const jinterfaces_TimeTypeUtil = " "
const jclassname_TimeTypeUtil = "org.allbinary.time.TimeTypeUtil"
var NIGHT = "Night"
var DAY = "Day"
static var instance = null
static func jget_instance():
    jclinit_TimeTypeUtil()
    return instance
static func jset_instance(value):
    jclinit_TimeTypeUtil()
    instance = value
    return value

static var jclinitstate_TimeTypeUtil = false
static func jclinit_TimeTypeUtil():
    if jclinitstate_TimeTypeUtil:
        return
    jclinitstate_TimeTypeUtil = true
    instance = TimeTypeUtil.new().jinit_TimeTypeUtil_0()

func jfields_TimeTypeUtil():
    return self

func jinit_TimeTypeUtil_0():
    jclinit_TimeTypeUtil()
    super.jinit_JObject_0()
    self.jfields_TimeTypeUtil()
    return self

static func getInstance_0():
    jclinit_TimeTypeUtil()
    return TimeTypeUtil.instance

func isNight_0():
    var hoursOfDay = getHourOfDay_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return ((hoursOfDay < 6) or (hoursOfDay > 18))

func getHourOfDay_0():
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return calendar.get_1(Calendar.HOUR_OF_DAY)

func getNightOrDay_0():
    return (self.NIGHT if isNight_0() else self.DAY)

func getHourOfDay_1(timeInMillis):
    var calendar = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    calendar.setTimeInMillis_1(timeInMillis)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return calendar.get_1(Calendar.HOUR_OF_DAY)

func isNight_1(timeInMillis):
    var hoursOfDay = getHourOfDay_1(timeInMillis)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return ((hoursOfDay < 6) or (hoursOfDay > 18))

func getNightOrDay_1(timeInMillis):
    return (self.NIGHT if isNight_1(timeInMillis) else self.DAY)

