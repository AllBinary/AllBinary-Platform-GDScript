# Generated Code Do Not Modify
# package org.allbinary.input.media.image.capture
class_name ScreenScavangerRobot
extends JObject

const jinterfaces_ScreenScavangerRobot = " "
const jclassname_ScreenScavangerRobot = "org.allbinary.input.media.image.capture.ScreenScavangerRobot"
var logUtil = null
var commonStrings = null

func jfields_ScreenScavangerRobot():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_ScreenScavangerRobot_0():
    super.jinit_JObject_0()
    self.jfields_ScreenScavangerRobot()
    pass
    return self

func getScreenAsBufferedImages_0():
    self.logUtil.putF_3(self.commonStrings.START, self, "getScreenAsBufferedImages")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var dimScreenSize = Toolkit.getDefaultToolkit_0().getScreenSize_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var rectScreenSize = Rectangle.new().jinit_Rectangle_1(dimScreenSize)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var robotHashtable = InputRobotFactory.getInstance_0().get_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var bufferedImageArray = J.jnewarray(1, null)
    var index = 0
    var inputRobotInterface = robotHashtable.get_1("Java Robot")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    bufferedImageArray[index] = inputRobotInterface.createScreenCapture_1(rectScreenSize)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    self.logUtil.putF_3("Finish", self, "getScreenAsBufferedImages")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return bufferedImageArray

