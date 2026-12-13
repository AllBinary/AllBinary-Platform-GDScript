# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name AndroidKeyFactory
extends ActivityFractureUtil

const jinterfaces_AndroidKeyFactory = " "
const jclassname_AndroidKeyFactory = "org.allbinary.game.input.AndroidKeyFactory"
var logUtil = null
var UNKNOWN = null
var KEYCODE_BUTTON_L1 = null
var KEYCODE_BUTTON_R1 = null
var KEYCODE_BUTTON_THUMBR = null
var KEYCODE_BUTTON_THUMBL = null
var KEYCODE_BUTTON_START = null
var KEYCODE_BUTTON_MODE = null
var KEYCODE_BUTTON_B = null
var KEYCODE_BUTTON_A = null
var KEYCODE_BUTTON_X = null
var KEYCODE_BUTTON_Y = null
var KEYCODE_BUTTON_L2 = null
var KEYCODE_BUTTON_R2 = null
var KEYCODE_BUTTON_SELECT = null
var KEYCODE_BUTTON_C = null
var KEYCODE_BUTTON_Z = null
var KEYCODE_BUTTON_1 = null
var KEYCODE_BUTTON_10 = null
var KEYCODE_BUTTON_11 = null
var KEYCODE_BUTTON_12 = null
var KEYCODE_BUTTON_13 = null
var KEYCODE_BUTTON_14 = null
var KEYCODE_BUTTON_15 = null
var KEYCODE_BUTTON_16 = null
var KEYCODE_BUTTON_2 = null
var KEYCODE_BUTTON_3 = null
var KEYCODE_BUTTON_4 = null
var KEYCODE_BUTTON_5 = null
var KEYCODE_BUTTON_6 = null
var KEYCODE_BUTTON_7 = null
var KEYCODE_BUTTON_8 = null
var KEYCODE_BUTTON_9 = null
var SOFT_LEFT = null
var SOFT_RIGHT = null
var HOME = null
var BACK = null
var CALL = null
var ENDCALL = null
var ZERO = null
var ONE = null
var TWO = null
var THREE = null
var FOUR = null
var FIVE = null
var SIX = null
var SEVEN = null
var EIGHT = null
var NINE = null
var STAR = null
var POUND = null
var DPAD_UP = null
var DPAD_DOWN = null
var DPAD_LEFT = null
var DPAD_RIGHT = null
var DPAD_CENTER = null
var VOLUME_UP = null
var VOLUME_DOWN = null
var POWER = null
var CAMERA = null
var CLEAR = null
var A = null
var B = null
var C = null
var D = null
var E = null
var F = null
var G = null
var H = null
var I = null
var J = null
var K = null
var L = null
var M = null
var N = null
var O = null
var P = null
var Q = null
var R = null
var S = null
var T = null
var U = null
var V = null
var W = null
var X = null
var Y = null
var Z = null
var COMMA = null
var PERIOD = null
var ALT_LEFT = null
var ALT_RIGHT = null
var SHIFT_LEFT = null
var SHIFT_RIGHT = null
var TAB = null
var SPACE = null
var SYM = null
var EXPLORER = null
var ENVELOPE = null
var ENTER = null
var DEL = null
var GRAVE = null
var MINUS = null
var EQUALS = null
var LEFT_BRACKET = null
var RIGHT_BRACKET = null
var BACKSLASH = null
var SEMICOLON = null
var APOSTROPHE = null
var SLASH = null
var AT = null
var NUM = null
var HEADSETHOOK = null
var FOCUS = null
var PLUS = null
var MENU = null
var NOTIFICATION = null
var SEARCH = null

func jfields_AndroidKeyFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.UNKNOWN = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_UNKNOWN(), "UNKNOWN")
    self.KEYCODE_BUTTON_L1 = self.UNKNOWN
    self.KEYCODE_BUTTON_R1 = self.UNKNOWN
    self.KEYCODE_BUTTON_THUMBR = self.UNKNOWN
    self.KEYCODE_BUTTON_THUMBL = self.UNKNOWN
    self.KEYCODE_BUTTON_START = self.UNKNOWN
    self.KEYCODE_BUTTON_MODE = self.UNKNOWN
    self.KEYCODE_BUTTON_B = self.UNKNOWN
    self.KEYCODE_BUTTON_A = self.UNKNOWN
    self.KEYCODE_BUTTON_X = self.UNKNOWN
    self.KEYCODE_BUTTON_Y = self.UNKNOWN
    self.KEYCODE_BUTTON_L2 = self.UNKNOWN
    self.KEYCODE_BUTTON_R2 = self.UNKNOWN
    self.KEYCODE_BUTTON_SELECT = self.UNKNOWN
    self.KEYCODE_BUTTON_C = self.UNKNOWN
    self.KEYCODE_BUTTON_Z = self.UNKNOWN
    self.KEYCODE_BUTTON_1 = self.UNKNOWN
    self.KEYCODE_BUTTON_10 = self.UNKNOWN
    self.KEYCODE_BUTTON_11 = self.UNKNOWN
    self.KEYCODE_BUTTON_12 = self.UNKNOWN
    self.KEYCODE_BUTTON_13 = self.UNKNOWN
    self.KEYCODE_BUTTON_14 = self.UNKNOWN
    self.KEYCODE_BUTTON_15 = self.UNKNOWN
    self.KEYCODE_BUTTON_16 = self.UNKNOWN
    self.KEYCODE_BUTTON_2 = self.UNKNOWN
    self.KEYCODE_BUTTON_3 = self.UNKNOWN
    self.KEYCODE_BUTTON_4 = self.UNKNOWN
    self.KEYCODE_BUTTON_5 = self.UNKNOWN
    self.KEYCODE_BUTTON_6 = self.UNKNOWN
    self.KEYCODE_BUTTON_7 = self.UNKNOWN
    self.KEYCODE_BUTTON_8 = self.UNKNOWN
    self.KEYCODE_BUTTON_9 = self.UNKNOWN
    self.SOFT_LEFT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SOFT_LEFT(), "SOFT_LEFT")
    self.SOFT_RIGHT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SOFT_RIGHT(), "SOFT_RIGHT")
    self.HOME = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_HOME(), "HOME")
    self.BACK = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BACK(), "BACK")
    self.CALL = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_CALL(), "CALL")
    self.ENDCALL = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_ENDCALL(), "ENDCALL")
    self.ZERO = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_0(), CommonPhoneStrings.getInstance_0().ZERO)
    self.ONE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_1(), CommonPhoneStrings.getInstance_0().ONE)
    self.TWO = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_2(), CommonPhoneStrings.getInstance_0().TWO)
    self.THREE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_3(), CommonPhoneStrings.getInstance_0().THREE)
    self.FOUR = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_4(), CommonPhoneStrings.getInstance_0().FOUR)
    self.FIVE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_5(), CommonPhoneStrings.getInstance_0().FIVE)
    self.SIX = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_6(), CommonPhoneStrings.getInstance_0().SIX)
    self.SEVEN = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_7(), CommonPhoneStrings.getInstance_0().SEVEN)
    self.EIGHT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_8(), CommonPhoneStrings.getInstance_0().EIGHT)
    self.NINE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_9(), CommonPhoneStrings.getInstance_0().NINE)
    self.STAR = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_STAR(), CommonPhoneStrings.getInstance_0().STAR)
    self.POUND = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_POUND(), CommonPhoneStrings.getInstance_0().POUND)
    self.DPAD_UP = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_DPAD_UP(), "UP")
    self.DPAD_DOWN = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_DPAD_DOWN(), "DOWN")
    self.DPAD_LEFT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_DPAD_LEFT(), "LEFT")
    self.DPAD_RIGHT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_DPAD_RIGHT(), "RIGHT")
    self.DPAD_CENTER = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_DPAD_CENTER(), "CENTER")
    self.VOLUME_UP = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_VOLUME_UP(), "VOLUME_UP")
    self.VOLUME_DOWN = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_VOLUME_DOWN(), "VOLUME_DOWN")
    self.POWER = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_POWER(), "POWER")
    self.CAMERA = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_CAMERA(), "CAMERA")
    self.CLEAR = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_CLEAR(), "CLEAR")
    self.A = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_A(), "A")
    self.B = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_B(), "B")
    self.C = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_C(), "C")
    self.D = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_D(), "D")
    self.E = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_E(), "E")
    self.F = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_F(), "F")
    self.G = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_G(), "G")
    self.H = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_H(), "H")
    self.I = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_I(), "I")
    self.J = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_J(), "J")
    self.K = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_K(), "K")
    self.L = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_L(), "L")
    self.M = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_M(), "M")
    self.N = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_N(), "N")
    self.O = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_O(), "O")
    self.P = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_P(), "P")
    self.Q = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_Q(), "Q")
    self.R = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_R(), "R")
    self.S = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_S(), "S")
    self.T = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_T(), "T")
    self.U = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_U(), "U")
    self.V = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_V(), "V")
    self.W = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_W(), "W")
    self.X = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_X(), "X")
    self.Y = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_Y(), "Y")
    self.Z = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_Z(), "Z")
    self.COMMA = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_COMMA(), "COMMA")
    self.PERIOD = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_PERIOD(), AbPathData.getInstance_0().EXTENSION_SEP)
    self.ALT_LEFT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_ALT_LEFT(), "ALT_LEFT")
    self.ALT_RIGHT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_ALT_RIGHT(), "ALT_RIGHT")
    self.SHIFT_LEFT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SHIFT_LEFT(), "SHIFT_LEFT")
    self.SHIFT_RIGHT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SHIFT_RIGHT(), "SHIFT_RIGHT")
    self.TAB = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_TAB(), "TAB")
    self.SPACE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SPACE(), "SPACE")
    self.SYM = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SYM(), "SYM")
    self.EXPLORER = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_EXPLORER(), "EXPLORER")
    self.ENVELOPE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_ENVELOPE(), "ENVELOPE")
    self.ENTER = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_ENTER(), "ENTER")
    self.DEL = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_DEL(), "DEL")
    self.GRAVE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_GRAVE(), "GRAVE")
    self.MINUS = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_MINUS(), "MINUS")
    self.EQUALS = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_EQUALS(), "EQUALS")
    self.LEFT_BRACKET = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_LEFT_BRACKET(), "LEFT_BRACKET")
    self.RIGHT_BRACKET = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_RIGHT_BRACKET(), "RIGHT_BRACKET")
    self.BACKSLASH = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_BACKSLASH(), "BACKSLASH")
    self.SEMICOLON = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SEMICOLON(), "SEMICOLON")
    self.APOSTROPHE = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_APOSTROPHE(), "APOSTROPHE")
    self.SLASH = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SLASH(), "SLASH")
    self.AT = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_AT(), "AT")
    self.NUM = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_NUM(), "NUM")
    self.HEADSETHOOK = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_HEADSETHOOK(), "HEADSETHOOK")
    self.FOCUS = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_FOCUS(), "FOCUS")
    self.PLUS = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_PLUS(), "PLUS")
    self.MENU = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_MENU(), "MENU")
    self.NOTIFICATION = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_NOTIFICATION(), "NOTIFICATION")
    self.SEARCH = AndroidGameKey.new().jinit_AndroidGameKey_2(KeyEvent.jget_KEYCODE_SEARCH(), "SEARCH")
    return self

func jinit_AndroidKeyFactory_0():
    super.jinit_ActivityFractureUtil_0()
    self.jfields_AndroidKeyFactory()
    return self

func init_0():
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3("Start/End", self, commonStrings.INIT)
    if JThrowable.any_pending and JThrowable.pending != null: return

func isSubmission_1(input):
    if J.jsame(input, self.ENTER):
        return true
    elif J.jsame(input, self.DPAD_CENTER):
        return true
    return false

func isDelete_1(input):
    return false

func isBackSpace_1(input):
    if J.jsame(input, self.DEL):
        return true
    return false

func isLeft_1(input):
    if J.jsame(input, self.DPAD_LEFT):
        return true
    return false

func isRight_1(input):
    if J.jsame(input, self.DPAD_RIGHT):
        return true
    return false

func isUp_1(input):
    if J.jsame(input, self.DPAD_UP):
        return true
    return false

func isDown_1(input):
    if J.jsame(input, self.DPAD_DOWN):
        return true
    return false

func isEnter_1(input):
    if J.jsame(input, self.DPAD_CENTER):
        return true
    elif J.jsame(input, self.ENTER):
        return true
    elif J.jsame(input, self.CALL):
        return true
    return false

