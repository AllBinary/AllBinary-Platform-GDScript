# Generated Code Do Not Modify
# package views.admin.storefront.statistics
class_name StoreFrontStatisticsComponent
extends HttpStoreComponentView

const jinterfaces_StoreFrontStatisticsComponent = " "
const jclassname_StoreFrontStatisticsComponent = "views.admin.storefront.statistics.StoreFrontStatisticsComponent"
var logUtil = null
var newStoreFrontInterface = null
var domNodeInterface = null

func jfields_StoreFrontStatisticsComponent():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StoreFrontStatisticsComponent_1(transformInfoInterface):
    super.jinit_HttpStoreComponentView_1(transformInfoInterface)
    self.jfields_StoreFrontStatisticsComponent()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.newStoreFrontInterface = StoreFrontFactory.getInstance_1(transformInfoInterface.getStoreName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.domNodeInterface = RealTimeStoreFrontStatisticsView.new().jinit_RealTimeStoreFrontStatisticsView_2(RealTimeStoreFrontStatistics.new().jinit_RealTimeStoreFrontStatistics_1(self.newStoreFrontInterface), getWeblisketSession_0().getRole_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func addDomNodeInterfaces_0():
    addDomNodeInterface_1(self.domNodeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return

func view_0():
    while true:
        addDomNodeInterfaces_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN67780 = super.view_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN67780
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

