# Generated Code Do Not Modify
# package tags.transform.info
class_name TransformInfoTag
extends ModifyTag

const jinterfaces_TransformInfoTag = " "
const jclassname_TransformInfoTag = "tags.transform.info.TransformInfoTag"
var logUtil = null
var name = null
var storeName = null
var objectFile = null
var anyType = null
var objectConfigFile = null
var objectConfig = null
var templateFile = null
var template = null
var dataFile = null
var data = null
var type = null

func jfields_TransformInfoTag():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_TransformInfoTag_0():
    super.jinit_ModifyTag_1(TransformInfoRequestHelperFactory.new().jinit_TransformInfoRequestHelperFactory_0())
    self.jfields_TransformInfoTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_TransformInfoTag_1(tagHelperFactoryInterface):
    super.jinit_ModifyTag_1(tagHelperFactoryInterface)
    self.jfields_TransformInfoTag()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setName_1(value):
    self.name = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().NAME, self.name)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setStoreName_1(value):
    self.storeName = value
    getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().NAME, self.storeName)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setObjectFile_1(value):
    self.objectFile = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().OBJECTFILENAME, self.objectFile)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setObject_1(value):
    self.anyType = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().OBJECT, self.anyType)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTemplateFile_1(value):
    self.templateFile = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().TEMPLATEFILENAME, self.templateFile)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setTemplate_1(value):
    self.template = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().TEMPLATE, self.template)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDataFile_1(value):
    self.dataFile = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().DATAFILENAME, self.dataFile)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setData_1(value):
    self.data = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().DATA, self.data)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setObjectConfigFile_1(value):
    self.objectConfigFile = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().OBJECTCONFIGFILENAME, self.objectConfigFile)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setObjectConfig_1(value):
    self.objectConfig = value
    getPropertiesHashMap_0().put_2(TransformInfoData.getInstance_0().OBJECTCONFIG, self.objectConfig)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setType_1(value):
    self.type = value
    getPropertiesHashMap_0().put_2(OutputTypeData.getInstance_0().NAME, self.type)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().JSPTAG):
        self.logUtil.putF_3((J.jstrs("TransformInfoTag type set: ") + J.jstrs(self.type)), self, "setType")
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getName_0():
    return self.name

func getObjectFile_0():
    return self.objectFile

func doStartTag_0():
    while true:
        var jreturnN69498 = super.doStartTag_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69498
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        AbResponseHandler.sendJspTagRedirect_2(self.pageContext, e)
        if JThrowable.any_pending and JThrowable.pending != null: return 0
        return J.jstaticof(TransformInfoTag, "SKIP_BODY")
    if JThrowable.any_pending and JThrowable.pending != null: return 0

