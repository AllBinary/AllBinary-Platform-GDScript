# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.template.util
class_name TransformTemplateCustomizerUtil
extends JObject

const jinterfaces_TransformTemplateCustomizerUtil = " "
const jclassname_TransformTemplateCustomizerUtil = "org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil"
var logUtil = null
var CUSTOMIZER_NAME = null
var BODY_VIEWNAMEKEY = null
var TITLE_VIEWNAMEKEY = null
var GLOBALS_NEW = null
var GLOBALS_INSERT = null
var GLOBALS_DELETE = null
var GLOBALS_EDIT = null
var GLOBALS_UPDATE = null
static var instance = null
static func jget_instance():
    jclinit_TransformTemplateCustomizerUtil()
    return instance
static func jset_instance(value):
    jclinit_TransformTemplateCustomizerUtil()
    instance = value
    return value

static var jclinitstate_TransformTemplateCustomizerUtil = false
static func jclinit_TransformTemplateCustomizerUtil():
    if jclinitstate_TransformTemplateCustomizerUtil:
        return
    jclinitstate_TransformTemplateCustomizerUtil = true
    instance = TransformTemplateCustomizerUtil.new().jinit_TransformTemplateCustomizerUtil_0()

func jfields_TransformTemplateCustomizerUtil():
    self.logUtil = LogUtil.getInstance_0()
    return self

static func getInstance_0():
    jclinit_TransformTemplateCustomizerUtil()
    return TransformTemplateCustomizerUtil.instance

func jinit_TransformTemplateCustomizerUtil_0():
    jclinit_TransformTemplateCustomizerUtil()
    super.jinit_JObject_0()
    self.jfields_TransformTemplateCustomizerUtil()
    var commonStrings = CommonStrings.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var SPACE = CommonSeps.getInstance_0().SPACE
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.CUSTOMIZER_NAME = (J.jstrs(SPACE) + J.jstr(CustomizerTransformInfoData.NAME))
    self.BODY_VIEWNAMEKEY = (J.jstrs(SPACE) + J.jstr(BodyData.getInstance_0().VIEWNAMEKEY))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.TITLE_VIEWNAMEKEY = (J.jstrs(SPACE) + J.jstr(TitleData.getInstance_0().VIEWNAMEKEY))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.GLOBALS_NEW = (J.jstr(GLOBALS2.NEW) + J.jstrs(SPACE))
    self.GLOBALS_INSERT = (J.jstrs(commonStrings.INSERT) + J.jstrs(SPACE))
    self.GLOBALS_DELETE = (J.jstrs(commonStrings.DELETE) + J.jstrs(SPACE))
    self.GLOBALS_EDIT = (J.jstr(GLOBALS2.EDIT) + J.jstrs(SPACE))
    self.GLOBALS_UPDATE = (J.jstrs(commonStrings.UPDATE) + J.jstrs(SPACE))
    return self

func getPageNameHack_2(viewName, storeName):
    var SPACE = CommonSeps.getInstance_0().SPACE
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var ONE_EMPTY_STRING_ARRAY = StringUtil.getInstance_0().ONE_EMPTY_STRING_ARRAY
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = StdUtil.getInstance_0().createHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([(J.jstrs(viewName) + J.jstrs(SPACE))], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([(J.jstrs(storeName) + J.jstrs(SPACE))], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.CUSTOMIZER_NAME], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.BODY_VIEWNAMEKEY], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.TITLE_VIEWNAMEKEY], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.GLOBALS_NEW], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.GLOBALS_INSERT], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.GLOBALS_DELETE], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.GLOBALS_EDIT], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    hashMap.put_2([self.GLOBALS_UPDATE], ONE_EMPTY_STRING_ARRAY)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var replace = null
    var rootViewName = replace.all_1(viewName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().VIEW):
        self.logUtil.putF_3((J.jstrs("RootViewName for ObjectConfig: ") + J.jstrs(rootViewName)), self, "getPageNameHack")
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return rootViewName

