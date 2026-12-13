# Generated Code Do Not Modify
# package org.allbinary.input.media.image
class_name InputImageType
extends JObject

const jinterfaces_InputImageType = " "
const jclassname_InputImageType = "org.allbinary.input.media.image.InputImageType"
var name = null
var index = 0
static var hashMap = null
static func jget_hashMap():
    jclinit_InputImageType()
    return hashMap
static func jset_hashMap(value):
    jclinit_InputImageType()
    hashMap = value
    return value
static var TYPE_VECTOR = null
static func jget_TYPE_VECTOR():
    jclinit_InputImageType()
    return TYPE_VECTOR
static func jset_TYPE_VECTOR(value):
    jclinit_InputImageType()
    TYPE_VECTOR = value
    return value
static var CAPTURE = null
static func jget_CAPTURE():
    jclinit_InputImageType()
    return CAPTURE
static func jset_CAPTURE(value):
    jclinit_InputImageType()
    CAPTURE = value
    return value
static var COMPARISON = null
static func jget_COMPARISON():
    jclinit_InputImageType()
    return COMPARISON
static func jset_COMPARISON(value):
    jclinit_InputImageType()
    COMPARISON = value
    return value
static var MOTION = null
static func jget_MOTION():
    jclinit_InputImageType()
    return MOTION
static func jset_MOTION(value):
    jclinit_InputImageType()
    MOTION = value
    return value

static var jclinitstate_InputImageType = false
static func jclinit_InputImageType():
    if jclinitstate_InputImageType:
        return
    jclinitstate_InputImageType = true
    hashMap = StdUtil.getInstance_0().createHashMap_0()
    TYPE_VECTOR = BasicArrayListD.new().jinit_BasicArrayListD_0()
    CAPTURE = InputImageType.new().jinit_InputImageType_2("Capture", 0)
    COMPARISON = InputImageType.new().jinit_InputImageType_2("Comparison", 1)
    MOTION = InputImageType.new().jinit_InputImageType_2("Motion", 2)

func jfields_InputImageType():
    return self

func jinit_InputImageType_2(name, index):
    jclinit_InputImageType()
    super.jinit_JObject_0()
    self.jfields_InputImageType()
    self.name = name
    self.index = index
    InputImageType.TYPE_VECTOR.add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    InputImageType.hashMap.put_2(getName_0(), self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toString_0():
    return (J.jstrs("ImageType: ") + J.jstrs(getName_0()))

func getName_0():
    return self.name

static func getInstance_1(imageTypeString):
    jclinit_InputImageType()
    return InputImageType.hashMap.get_1(imageTypeString)

static func getAllAsVector_0():
    jclinit_InputImageType()
    return InputImageType.TYPE_VECTOR

func getIndex_0():
    return self.index

