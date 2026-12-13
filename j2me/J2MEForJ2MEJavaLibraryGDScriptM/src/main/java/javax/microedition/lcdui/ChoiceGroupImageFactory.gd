# Generated Code Do Not Modify
# package javax.microedition.lcdui
class_name ChoiceGroupImageFactory
extends JObject

const jinterfaces_ChoiceGroupImageFactory = " "
const jclassname_ChoiceGroupImageFactory = "javax.microedition.lcdui.ChoiceGroupImageFactory"
var multiOff = null
var multiOn = null
var radioOff = null
var radioOn = null
var midpUtil = null
var imgMultiOffO = null
var imgMultiOnO = null
var imgRadioOffO = null
var imgRadioOnO = null
var imgMultiOff = null
var imgMultiOn = null
var imgRadioOff = null
var imgRadioOn = null
var imageArray = null
static var instance = null
static func jget_instance():
    jclinit_ChoiceGroupImageFactory()
    return instance
static func jset_instance(value):
    jclinit_ChoiceGroupImageFactory()
    instance = value
    return value

static var jclinitstate_ChoiceGroupImageFactory = false
static func jclinit_ChoiceGroupImageFactory():
    if jclinitstate_ChoiceGroupImageFactory:
        return
    jclinitstate_ChoiceGroupImageFactory = true
    instance = ChoiceGroupImageFactory.new().jinit_ChoiceGroupImageFactory_0()

func jfields_ChoiceGroupImageFactory():
    self.multiOff = [(((int(J.jint(-119)) + 0x80) & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, (((int(J.jint(-12)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-117)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 6, 80, 76, 84, 69, (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-57)) + 0x80) & 0xFF) - 0x80), 75, (((int(J.jint(-33)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-8)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 30, 73, 68, 65, 84, 120, (((int(J.jint(-38)) + 0x80) & 0xFF) - 0x80), 99, 96, 96, 96, 96, 12, 101, (((int(J.jint(-8)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-51)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-32)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), 32, (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-60)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-128)) + 0x80) & 0xFF) - 0x80), 11, 51, (((int(J.jint(-122)) + 0x80) & 0xFF) - 0x80), 50, (((int(J.jint(-4)) + 0x80) & 0xFF) - 0x80), 6, 0, 63, 116, 3, 1, 53, (((int(J.jint(-108)) + 0x80) & 0xFF) - 0x80), 39, (((int(J.jint(-26)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 0, 73, 69, 78, 68, (((int(J.jint(-82)) + 0x80) & 0xFF) - 0x80), 66, 96, (((int(J.jint(-126)) + 0x80) & 0xFF) - 0x80)]
    self.multiOn = [(((int(J.jint(-119)) + 0x80) & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 10, 0, 0, 0, 11, 2, 3, 0, 0, 0, 59, 0, (((int(J.jint(-12)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-117)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 12, 80, 76, 84, 69, (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), 106, 106, 106, 2, 2, 2, 106, (((int(J.jint(-103)) + 0x80) & 0xFF) - 0x80), 14, (((int(J.jint(-47)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 53, 73, 68, 65, 84, 120, (((int(J.jint(-38)) + 0x80) & 0xFF) - 0x80), 99, 96, 96, 124, (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-16)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-77)) + 0x80) & 0xFF) - 0x80), 3, (((int(J.jint(-45)) + 0x80) & 0xFF) - 0x80), 65, (((int(J.jint(-111)) + 0x80) & 0xFF) - 0x80), 15, 76, 12, 108, 12, 76, 12, (((int(J.jint(-4)) + 0x80) & 0xFF) - 0x80), 12, 76, 12, 18, 12, 76, (((int(J.jint(-68)) + 0x80) & 0xFF) - 0x80), 127, 24, (((int(J.jint(-104)) + 0x80) & 0xFF) - 0x80), 126, 45, 96, 96, (((int(J.jint(-7)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-11)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-109)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-127)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-23)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-65)) + 0x80) & 0xFF) - 0x80), 3, 3, (((int(J.jint(-29)) + 0x80) & 0xFF) - 0x80), 127, (((int(J.jint(-122)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-113)) + 0x80) & 0xFF) - 0x80), 0, 5, 37, 12, (((int(J.jint(-34)) + 0x80) & 0xFF) - 0x80), 1, (((int(J.jint(-99)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-83)) + 0x80) & 0xFF) - 0x80), 100, 0, 0, 0, 0, 73, 69, 78, 68, (((int(J.jint(-82)) + 0x80) & 0xFF) - 0x80), 66, 96, (((int(J.jint(-126)) + 0x80) & 0xFF) - 0x80)]
    self.radioOff = [(((int(J.jint(-119)) + 0x80) & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, (((int(J.jint(-44)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-62)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-97)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-75)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 9, 80, 76, 84, 69, (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), 106, 106, 106, (((int(J.jint(-44)) + 0x80) & 0xFF) - 0x80), 13, (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-24)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 42, 73, 68, 65, 84, 120, (((int(J.jint(-38)) + 0x80) & 0xFF) - 0x80), 99, 96, 90, (((int(J.jint(-59)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), 32, (((int(J.jint(-63)) + 0x80) & 0xFF) - 0x80), 48, (((int(J.jint(-127)) + 0x80) & 0xFF) - 0x80), 65, (((int(J.jint(-127)) + 0x80) & 0xFF) - 0x80), 65, (((int(J.jint(-127)) + 0x80) & 0xFF) - 0x80), 41, (((int(J.jint(-127)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-31)) + 0x80) & 0xFF) - 0x80), 5, 19, 3, 3, 3, 50, 102, 80, 96, 80, 96, (((int(J.jint(-6)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-63)) + 0x80) & 0xFF) - 0x80), 80, (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-64)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-76)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-118)) + 0x80) & 0xFF) - 0x80), 1, 0, 113, 24, 5, 61, 73, (((int(J.jint(-68)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-100)) + 0x80) & 0xFF) - 0x80), 98, 0, 0, 0, 0, 73, 69, 78, 68, (((int(J.jint(-82)) + 0x80) & 0xFF) - 0x80), 66, 96, (((int(J.jint(-126)) + 0x80) & 0xFF) - 0x80)]
    self.radioOn = [(((int(J.jint(-119)) + 0x80) & 0xFF) - 0x80), 80, 78, 71, 13, 10, 26, 10, 0, 0, 0, 13, 73, 72, 68, 82, 0, 0, 0, 11, 0, 0, 0, 11, 2, 3, 0, 0, 0, (((int(J.jint(-44)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-62)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-97)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-75)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 12, 80, 76, 84, 69, (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-1)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-69)) + 0x80) & 0xFF) - 0x80), 106, 106, 106, 2, 2, 2, 106, (((int(J.jint(-103)) + 0x80) & 0xFF) - 0x80), 14, (((int(J.jint(-47)) + 0x80) & 0xFF) - 0x80), 0, 0, 0, 50, 73, 68, 65, 84, 120, (((int(J.jint(-38)) + 0x80) & 0xFF) - 0x80), 5, (((int(J.jint(-63)) + 0x80) & 0xFF) - 0x80), 65, 13, 0, 32, 12, 4, (((int(J.jint(-63)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-19)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-11)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-117)) + 0x80) & 0xFF) - 0x80), 1, 18, 68, (((int(J.jint(-100)) + 0x80) & 0xFF) - 0x80), 10, 52, 19, 94, 72, 64, 17, 101, (((int(J.jint(-122)) + 0x80) & 0xFF) - 0x80), 44, (((int(J.jint(-44)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-29)) + 0x80) & 0xFF) - 0x80), 98, (((int(J.jint(-52)) + 0x80) & 0xFF) - 0x80), 89, 77, (((int(J.jint(-102)) + 0x80) & 0xFF) - 0x80), 40, 2, 85, (((int(J.jint(-95)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-73)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-63)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-104)) + 0x80) & 0xFF) - 0x80), (((int(J.jint(-63)) + 0x80) & 0xFF) - 0x80), 37, (((int(J.jint(-117)) + 0x80) & 0xFF) - 0x80), 15, (((int(J.jint(-40)) + 0x80) & 0xFF) - 0x80), 119, 10, 41, 78, 26, (((int(J.jint(-79)) + 0x80) & 0xFF) - 0x80), 59, 0, 0, 0, 0, 73, 69, 78, 68, (((int(J.jint(-82)) + 0x80) & 0xFF) - 0x80), 66, 96, (((int(J.jint(-126)) + 0x80) & 0xFF) - 0x80)]
    self.midpUtil = MIDPUtil.getInstance_0()
    self.imgMultiOffO = self.midpUtil.createImageFromByteArray_3(self.multiOff, 0, J.jlen(self.multiOff))
    self.imgMultiOnO = self.midpUtil.createImageFromByteArray_3(self.multiOn, 0, J.jlen(self.multiOn))
    self.imgRadioOffO = self.midpUtil.createImageFromByteArray_3(self.radioOff, 0, J.jlen(self.radioOff))
    self.imgRadioOnO = self.midpUtil.createImageFromByteArray_3(self.radioOn, 0, J.jlen(self.radioOn))
    self.imgMultiOff = self.imgMultiOffO
    self.imgMultiOn = self.imgMultiOnO
    self.imgRadioOff = self.imgRadioOffO
    self.imgRadioOn = self.imgRadioOnO
    self.imageArray = [self.imgMultiOff, self.imgMultiOn, self.imgRadioOff, self.imgRadioOn]
    return self

func jinit_ChoiceGroupImageFactory_0():
    jclinit_ChoiceGroupImageFactory()
    super.jinit_JObject_0()
    self.jfields_ChoiceGroupImageFactory()
    return self

static func getInstance_0():
    jclinit_ChoiceGroupImageFactory()
    return ChoiceGroupImageFactory.instance

func getImageArray_0():
    return self.imageArray

func init_1(imageArray):
    self.imgMultiOff = imageArray[0]
    self.imageArray[0] = self.imgMultiOff
    self.imgMultiOn = imageArray[1]
    self.imageArray[1] = self.imgMultiOn
    self.imgRadioOff = imageArray[2]
    self.imageArray[2] = self.imgRadioOff
    self.imgRadioOn = imageArray[3]
    self.imageArray[3] = self.imgRadioOn

