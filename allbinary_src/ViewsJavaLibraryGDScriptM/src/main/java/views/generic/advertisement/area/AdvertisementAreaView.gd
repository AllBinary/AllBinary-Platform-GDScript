# Generated Code Do Not Modify
# package views.generic.advertisement.area
class_name AdvertisementAreaView
extends HttpStoreComponentView

const jinterfaces_AdvertisementAreaView = " DomNodeInterface "
const jclassname_AdvertisementAreaView = "views.generic.advertisement.area.AdvertisementAreaView"
var logUtil = null
var advertisementAreaName = null

func jfields_AdvertisementAreaView():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_AdvertisementAreaView_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_AdvertisementAreaView()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.advertisementAreaName = getPropertiesHashMap_0().get_1(AdvertisementAreaData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func toXmlNode_1(document):
    while true:
        var advertisementAreasEntityInterface = AdvertisementAreasEntityFactory.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var advertisementAreaInterface = advertisementAreasEntityInterface.get_2(getTransformInfoInterface_0().getStoreName_0(), self.advertisementAreaName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return J.jnil()
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.FAILURE, self, "toXmlNode", e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        JThrowable.jraise(e)
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN68089 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN68089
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

