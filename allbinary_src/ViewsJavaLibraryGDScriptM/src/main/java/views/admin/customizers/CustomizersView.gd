# Generated Code Do Not Modify
# package views.admin.customizers
class_name CustomizersView
extends HttpStoreComponentView

const jinterfaces_CustomizersView = " DomNodeInterface "
const jclassname_CustomizersView = "views.admin.customizers.CustomizersView"
var logUtil = null
var commonStrings = null
var customizersVector = null

func jfields_CustomizersView():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_CustomizersView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_CustomizersView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.customizersVector = TransformInfoEntityBuilder.getInstance_0().getNames_1(getWeblisketSession_0().getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        var node = document.createElement_1(TransformTemplateCustomizersData.NAME)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var unsortedCustomizerViewVector = BasicArrayListD.new().jinit_BasicArrayListD_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = self.customizersVector.size_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < size):
                var viewName = self.customizersVector.get_1(index)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if ((((J.s_indexOf_1(viewName, CustomizerTransformInfoData.NAME) > 0) and (J.s_indexOf_1(viewName, GLOBALS2.EDIT) > 0)) and (J.s_indexOf_1(viewName, BodyData.getInstance_0().VIEWNAMEKEY) > 0)) and (J.s_indexOf_1(viewName, TitleData.getInstance_0().VIEWNAMEKEY) > 0)):
                    unsortedCustomizerViewVector.add_1(viewName)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var objectArray = unsortedCustomizerViewVector.toArray_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        Arrays.sort_2(objectArray, StringComparator.new().jinit_StringComparator_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if true:
            var index = 0
            while (index < J.jlen(objectArray)):
                var viewName = objectArray[index]
                var viewNameNode = ModDomHelper.createNameValueNodes_4(document, TransformTemplateCustomizerData.NAME, viewName, TransformTemplateCustomizerUtil.getInstance_0().getPageNameHack_2(viewName, getWeblisketSession_0().getStoreName_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
                node.appendChild_1(viewNameNode)
                if JThrowable.any_pending and JThrowable.pending != null: break
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return node
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69781 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69781
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().TAGHELPERERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, "view()", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

