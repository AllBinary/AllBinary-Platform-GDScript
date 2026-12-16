# Generated Code Do Not Modify
# package org.allbinary.game.layer.unit
class_name UnitGameResources
extends BasicGameResources

const jinterfaces_UnitGameResources = " "
const jclassname_UnitGameResources = "org.allbinary.game.layer.unit.UnitGameResources"
var NAME = null
var RESOURCE_ICON_ANIMATION = null
var RESOURCE_ICON_BUILD = null
var RESOURCE_ICON = null
var ICON_SIZE_pUnitGameResources = "_64_by_64.png"
static var ICON = "_icon"
static func jget_ICON():
    jclinit_UnitGameResources()
    return ICON
static func jset_ICON(value):
    jclinit_UnitGameResources()
    ICON = value
    return value
static var BUILD = "_build"
static func jget_BUILD():
    jclinit_UnitGameResources()
    return BUILD
static func jset_BUILD(value):
    jclinit_UnitGameResources()
    BUILD = value
    return value
static var DESTROY = "_destroy"
static func jget_DESTROY():
    jclinit_UnitGameResources()
    return DESTROY
static func jset_DESTROY(value):
    jclinit_UnitGameResources()
    DESTROY = value
    return value
static var ICON_BUILD = null
static func jget_ICON_BUILD():
    jclinit_UnitGameResources()
    return ICON_BUILD
static func jset_ICON_BUILD(value):
    jclinit_UnitGameResources()
    ICON_BUILD = value
    return value

static var jclinitstate_UnitGameResources = false
static func jclinit_UnitGameResources():
    if jclinitstate_UnitGameResources:
        return
    jclinitstate_UnitGameResources = true
    ICON_BUILD = (J.jstrs("_icon") + J.jstrs(UnitGameResources.BUILD))

func jfields_UnitGameResources():
    self.NAME = StringUtil.getInstance_0().EMPTY_STRING
    self.RESOURCE_ICON_ANIMATION = StringUtil.getInstance_0().EMPTY_STRING
    self.RESOURCE_ICON_BUILD = StringUtil.getInstance_0().EMPTY_STRING
    self.RESOURCE_ICON = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_UnitGameResources_0():
    jclinit_UnitGameResources()
    super.jinit_BasicGameResources_0()
    self.jfields_UnitGameResources()
    pass
    return self

func append_2(ROOT, sizeString):
    super.append_2(ROOT, sizeString)
    if JThrowable.any_pending and JThrowable.pending != null: return
    var string = GameGraphicsResourceUtil.getInstance_0().getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().delete_2(0, J.d_length_0(BasicGameResources.jget_stringBuffer()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(ROOT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(UnitGameResources.DESTROY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(sizeString)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_DESTROY = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().delete_2(0, J.d_length_0(BasicGameResources.jget_stringBuffer()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(UnitGameResources.ICON)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(ROOT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_ICON_ANIMATION = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().delete_2(0, J.d_length_0(BasicGameResources.jget_stringBuffer()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(ROOT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(UnitGameResources.ICON)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(self.ICON_SIZE_pUnitGameResources)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_ICON = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().delete_2(0, J.d_length_0(BasicGameResources.jget_stringBuffer()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(ROOT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(UnitGameResources.ICON_BUILD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(self.ICON_SIZE_pUnitGameResources)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_ICON_BUILD = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getString_0():
    if AndroidUtil.isAndroid_0():
        return GameGraphicsResourceUtil.getInstance_0().getStringForFeature_1(GraphicsFeatureFactory.getInstance_0().SPRITE_QUARTER_ROTATION_GRAPHICS)
    else:
        return super.getString_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

