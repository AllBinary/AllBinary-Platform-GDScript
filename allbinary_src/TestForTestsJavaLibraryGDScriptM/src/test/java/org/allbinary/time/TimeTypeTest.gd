# Generated Code Do Not Modify
# package org.allbinary.time
class_name TimeTypeTest
extends JObject

const jinterfaces_TimeTypeTest = " "
const jclassname_TimeTypeTest = "org.allbinary.time.TimeTypeTest"

func jfields_TimeTypeTest():
    return self

func jinit_TimeTypeTest_0():
    super.jinit_JObject_0()
    self.jfields_TimeTypeTest()
    return self

static func millisForHourLocal_1(hour):
    var cal = Calendar.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    cal.set_2(Calendar.HOUR_OF_DAY, hour)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    cal.set_2(Calendar.MINUTE, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    cal.set_2(Calendar.SECOND, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    cal.set_2(Calendar.MILLISECOND, 0)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return cal.getTimeInMillis_0()

func isNight_returnsTrue_for_hours_less_than_6_0():
    for h in J.jiterable([0, 1, 2, 3, 4, 5]):
        var util = TestableTimeTypeUtil.new().jinit_TestableTimeTypeUtil_1(h)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertTrue_2(util.isNight_0(), (J.jstrs("Expected night for hour=") + J.jstr(h)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isNight_returnsTrue_for_hours_greater_than_18_0():
    for h in J.jiterable([19, 20, 21, 22, 23]):
        var util = TestableTimeTypeUtil.new().jinit_TestableTimeTypeUtil_1(h)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertTrue_2(util.isNight_0(), (J.jstrs("Expected night for hour=") + J.jstr(h)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isNight_returnsFalse_for_boundary_hours_6_and_18_0():
    for h in J.jiterable([6, 18]):
        var util = TestableTimeTypeUtil.new().jinit_TestableTimeTypeUtil_1(h)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertFalse_2(util.isNight_0(), (J.jstrs("Expected day for boundary hour=") + J.jstr(h)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNightOrDay_returns_expected_label_0():
    var nightUtil = TestableTimeTypeUtil.new().jinit_TestableTimeTypeUtil_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertEquals_2(nightUtil.NIGHT, nightUtil.getNightOrDay_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var dayUtil = TestableTimeTypeUtil.new().jinit_TestableTimeTypeUtil_1(12)
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertEquals_2(dayUtil.DAY, dayUtil.getNightOrDay_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getHourOfDay_long_converts_epoch_to_local_hour_0():
    var util = TimeTypeUtil.new().jinit_TimeTypeUtil_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    for h in J.jiterable([0, 6, 12, 18, 23]):
        var millis = TimeTypeTest.millisForHourLocal_1(h)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertEquals_3(h, util.getHourOfDay_1(millis), (J.jstrs("Hour mismatch for h=") + J.jstr(h)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func isNight_long_expected_ranges_0():
    var util = TimeTypeUtil.new().jinit_TimeTypeUtil_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    for h in J.jiterable([0, 1, 2, 3, 4, 5, 19, 20, 21, 22, 23]):
        var millis = TimeTypeTest.millisForHourLocal_1(h)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertTrue_2(util.isNight_1(millis), (J.jstrs("Expected night for hour=") + J.jstr(h)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    for h in J.jiterable([6, 7, 12, 18]):
        var millis = TimeTypeTest.millisForHourLocal_1(h)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertFalse_2(util.isNight_1(millis), (J.jstrs("Expected day for hour=") + J.jstr(h)))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getNightOrDay_long_consistency_0():
    var util = TimeTypeUtil.new().jinit_TimeTypeUtil_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var nightMillis = TimeTypeTest.millisForHourLocal_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var dayMillis = TimeTypeTest.millisForHourLocal_1(12)
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertEquals_2(util.NIGHT, util.getNightOrDay_1(nightMillis))
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertEquals_2(util.DAY, util.getNightOrDay_1(dayMillis))
    if JThrowable.any_pending and JThrowable.pending != null: return

func boundaries_day_for_long_based_api_0():
    var util = TimeTypeUtil.new().jinit_TimeTypeUtil_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    for h in J.jiterable([6, 18]):
        var millis = TimeTypeTest.millisForHourLocal_1(h)
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertFalse_1(util.isNight_1(millis))
        if JThrowable.any_pending and JThrowable.pending != null: return
        Assertions.assertEquals_2(util.DAY, util.getNightOrDay_1(millis))
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func constants_accessible_and_stable_0():
    var util = TimeTypeUtil.new().jinit_TimeTypeUtil_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertEquals_2("Night", util.NIGHT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertEquals_2("Day", util.DAY)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getInstance_returns_same_singleton_0():
    var a = TimeTypeUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var b = TimeTypeUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    Assertions.assertSame_2(a, b)
    if JThrowable.any_pending and JThrowable.pending != null: return
class TestableTimeTypeUtil extends TimeTypeUtil:
    const jinterfaces_TestableTimeTypeUtil = " "
    const jclassname_TestableTimeTypeUtil = "org.allbinary.time.TestableTimeTypeUtil"
    var hour = 0
    
    func jfields_TestableTimeTypeUtil():
        return self
    
    func jinit_TestableTimeTypeUtil_1(hour):
        super.jinit_TimeTypeUtil_0()
        self.jfields_TestableTimeTypeUtil()
        self.hour = hour
        return self
    
    func getHourOfDay_0():
        return self.hour

