# Generated Code Do Not Modify
# package org.allbinary.logic.visual.media
class_name MediaData
extends JObject

const jinterfaces_MediaData = " "
const jclassname_MediaData = "org.allbinary.logic.visual.media.MediaData"
var name = null
var type = null
var extension = null
static var hashMap = null
static func jget_hashMap():
    jclinit_MediaData()
    return hashMap
static func jset_hashMap(value):
    jclinit_MediaData()
    hashMap = value
    return value

static var jclinitstate_MediaData = false
static func jclinit_MediaData():
    if jclinitstate_MediaData:
        return
    jclinitstate_MediaData = true
    hashMap = StdUtil.getInstance_0().createHashMap_0()

func jfields_MediaData():
    return self

func jinit_MediaData_1(a_Name):
    jclinit_MediaData()
    super.jinit_JObject_0()
    self.jfields_MediaData()
    self.name = a_Name
    self.extension = (J.jstrs(".") + J.jstrs(self.name))
    self.type = MediaTypeData.getInstance_0().NOT_RESIZABLE_MEDIA
    if JThrowable.any_pending and JThrowable.pending != null: return self
    MediaData.hashMap.put_2(a_Name, self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func getType_0():
    return self.type

func getExtension_0():
    return self.extension

func isConvertableTo_1(mediaData):
    if (J.jsame(self, MediaDataFactory.getInstance_0().GIF) and J.jsame(mediaData, MediaDataFactory.getInstance_0().JPG)):
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func toString_0():
    return getName_0()

static func get_1(a_Name):
    jclinit_MediaData()
    var mediaData = MediaData.hashMap.get_1(a_Name)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (mediaData != null):
        return mediaData
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("No Such MediaData"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getDefault_0():
    jclinit_MediaData()
    return MediaDataFactory.getInstance_0().JPG

static func toHashMap_0():
    jclinit_MediaData()
    return MediaData.hashMap

