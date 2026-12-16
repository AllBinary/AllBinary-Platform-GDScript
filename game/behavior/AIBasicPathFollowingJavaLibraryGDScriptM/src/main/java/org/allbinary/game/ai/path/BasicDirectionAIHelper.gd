# Generated Code Do Not Modify
# package org.allbinary.game.ai.path
class_name BasicDirectionAIHelper
extends JObject

const jinterfaces_BasicDirectionAIHelper = " "
const jclassname_BasicDirectionAIHelper = "org.allbinary.game.ai.path.BasicDirectionAIHelper"
var name_pBasicDirectionAIHelper = null
var angleInfo_pBasicDirectionAIHelper = null

func jfields_BasicDirectionAIHelper():
    return self

func jinit_BasicDirectionAIHelper_2(name, angleInfo):
    super.jinit_JObject_0()
    self.jfields_BasicDirectionAIHelper()
    self.name_pBasicDirectionAIHelper = name
    self.angleInfo_pBasicDirectionAIHelper = angleInfo
    return self

func turnAI_1(frame):
    var keyDirection = J.jint(-1)
    var directionAngle = self.angleInfo_pBasicDirectionAIHelper.getAngleIncrementInfo_0().getFrameAngle_1(frame)
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var angle = self.angleInfo_pBasicDirectionAIHelper.getAngle_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var degrees = Math.abs_1((((int(directionAngle - angle) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (degrees < 180):
        if (angle > directionAngle):
            keyDirection = Canvas.jget_LEFT()
        elif (angle < directionAngle):
            keyDirection = Canvas.jget_RIGHT()
    else:
        if (angle > directionAngle):
            keyDirection = Canvas.jget_RIGHT()
        elif (angle < directionAngle):
            keyDirection = Canvas.jget_LEFT()
    return keyDirection

func getAIKeyPressed_1(frame):
    var angle = J.jshort(self.angleInfo_pBasicDirectionAIHelper.getAngleIncrementInfo_0().getFrameAngle_1(J.d_intValue_0(frame)))
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if (self.angleInfo_pBasicDirectionAIHelper.getAngle_0() != angle):
        return turnAI_1(J.d_intValue_0(frame))
    else:
        return Canvas.jget_UP()
    if JThrowable.any_pending and JThrowable.pending != null: return 0

func getAIKeyPressedFromDirection_1(geographicMapDirectionData):
    var keyDirection = J.jint(-1)
    var angleIncrementInfo = self.angleInfo_pBasicDirectionAIHelper.getAngleIncrementInfo_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    var directionFactory = DirectionFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    if J.jsame(geographicMapDirectionData, directionFactory.DOWN):
        keyDirection = getAIKeyPressed_1(angleIncrementInfo.DOWN_FRAME)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    elif J.jsame(geographicMapDirectionData, directionFactory.UP):
        keyDirection = getAIKeyPressed_1(angleIncrementInfo.UP_FRAME)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    elif J.jsame(geographicMapDirectionData, directionFactory.LEFT):
        keyDirection = getAIKeyPressed_1(angleIncrementInfo.LEFT_FRAME)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    elif J.jsame(geographicMapDirectionData, directionFactory.RIGHT):
        keyDirection = getAIKeyPressed_1(angleIncrementInfo.RIGHT_FRAME)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
    if JThrowable.any_pending and JThrowable.pending != null: return 0
    return keyDirection

func getAngleInfoP_0():
    return self.angleInfo_pBasicDirectionAIHelper

func getName_0():
    return self.name_pBasicDirectionAIHelper

