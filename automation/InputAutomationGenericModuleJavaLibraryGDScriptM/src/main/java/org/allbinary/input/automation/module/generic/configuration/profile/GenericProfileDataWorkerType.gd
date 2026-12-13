# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
class_name GenericProfileDataWorkerType
extends JObject

const jinterfaces_GenericProfileDataWorkerType = " GenericProfileDataWorkerTypeInterface "
const jclassname_GenericProfileDataWorkerType = "org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType"
var name = null
static var hashMap = null
static func jget_hashMap():
    jclinit_GenericProfileDataWorkerType()
    return hashMap
static func jset_hashMap(value):
    jclinit_GenericProfileDataWorkerType()
    hashMap = value
    return value
static var SAVED_CAPTURE = null
static func jget_SAVED_CAPTURE():
    jclinit_GenericProfileDataWorkerType()
    return SAVED_CAPTURE
static func jset_SAVED_CAPTURE(value):
    jclinit_GenericProfileDataWorkerType()
    SAVED_CAPTURE = value
    return value
static var SCREEN_CAPTURE = null
static func jget_SCREEN_CAPTURE():
    jclinit_GenericProfileDataWorkerType()
    return SCREEN_CAPTURE
static func jset_SCREEN_CAPTURE(value):
    jclinit_GenericProfileDataWorkerType()
    SCREEN_CAPTURE = value
    return value
static var COMPARISON = null
static func jget_COMPARISON():
    jclinit_GenericProfileDataWorkerType()
    return COMPARISON
static func jset_COMPARISON(value):
    jclinit_GenericProfileDataWorkerType()
    COMPARISON = value
    return value
static var MOTION = null
static func jget_MOTION():
    jclinit_GenericProfileDataWorkerType()
    return MOTION
static func jset_MOTION(value):
    jclinit_GenericProfileDataWorkerType()
    MOTION = value
    return value

static var jclinitstate_GenericProfileDataWorkerType = false
static func jclinit_GenericProfileDataWorkerType():
    if jclinitstate_GenericProfileDataWorkerType:
        return
    jclinitstate_GenericProfileDataWorkerType = true
    hashMap = StdUtil.getInstance_0().createHashMap_0()
    SAVED_CAPTURE = SavedCaptureGenericProfileDataWorkerType.SAVED_CAPTURE
    SCREEN_CAPTURE = GenericProfileDataWorkerType.new().jinit_GenericProfileDataWorkerType_1((J.jstrs("Screen ") + J.jstrs(InputImageType.CAPTURE.getName_0())))
    COMPARISON = GenericProfileDataWorkerType.new().jinit_GenericProfileDataWorkerType_1(InputImageType.COMPARISON.getName_0())
    MOTION = GenericProfileDataWorkerType.new().jinit_GenericProfileDataWorkerType_1(InputImageType.MOTION.getName_0())

func jfields_GenericProfileDataWorkerType():
    return self

func jinit_GenericProfileDataWorkerType_1(name):
    jclinit_GenericProfileDataWorkerType()
    super.jinit_JObject_0()
    self.jfields_GenericProfileDataWorkerType()
    setName_1(name)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    GenericProfileDataWorkerType.hashMap.put_2(getName_0(), self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func setName_1(name):
    self.name = name

func toXmlNode_1(document):
    var node = ModDomHelper.createTextNode_3(document, GenericProfileDataWorkerData.NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

func toString_0():
    return (J.jstrs("GenericProfileDataWorkerType: ") + J.jstrs(getName_0()))

static func getInstance_1(node):
    jclinit_GenericProfileDataWorkerType()
    var name = DomNodeHelper.getTextNodeValue_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GenericProfileDataWorkerType.hashMap.get_1(name)

