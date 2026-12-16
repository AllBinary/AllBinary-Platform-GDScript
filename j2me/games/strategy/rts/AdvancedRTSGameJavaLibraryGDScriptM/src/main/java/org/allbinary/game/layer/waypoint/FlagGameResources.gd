# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name FlagGameResources
extends BasicGameResources

const jinterfaces_FlagGameResources = " "
const jclassname_FlagGameResources = "org.allbinary.game.layer.waypoint.FlagGameResources"
var NAME = null
var RESOURCE_ICON_ANIMATION = null
var RESOURCE_ICON_BUILD = null
var RESOURCE_ICON = null
var ICON_SIZE_pFlagGameResources = "_64_by_64.png"
static var ICON = "_icon"
static func jget_ICON():
    jclinit_FlagGameResources()
    return ICON
static func jset_ICON(value):
    jclinit_FlagGameResources()
    ICON = value
    return value
static var BUILD = "_build"
static func jget_BUILD():
    jclinit_FlagGameResources()
    return BUILD
static func jset_BUILD(value):
    jclinit_FlagGameResources()
    BUILD = value
    return value
static var DESTROY = "_destroy"
static func jget_DESTROY():
    jclinit_FlagGameResources()
    return DESTROY
static func jset_DESTROY(value):
    jclinit_FlagGameResources()
    DESTROY = value
    return value
static var ICON_BUILD = null
static func jget_ICON_BUILD():
    jclinit_FlagGameResources()
    return ICON_BUILD
static func jset_ICON_BUILD(value):
    jclinit_FlagGameResources()
    ICON_BUILD = value
    return value

static var jclinitstate_FlagGameResources = false
static func jclinit_FlagGameResources():
    if jclinitstate_FlagGameResources:
        return
    jclinitstate_FlagGameResources = true
    ICON_BUILD = (J.jstrs("_icon") + J.jstrs(FlagGameResources.BUILD))

func jfields_FlagGameResources():
    self.NAME = StringUtil.getInstance_0().EMPTY_STRING
    self.RESOURCE_ICON_ANIMATION = StringUtil.getInstance_0().EMPTY_STRING
    self.RESOURCE_ICON_BUILD = StringUtil.getInstance_0().EMPTY_STRING
    self.RESOURCE_ICON = StringUtil.getInstance_0().EMPTY_STRING
    return self

func jinit_FlagGameResources_0():
    jclinit_FlagGameResources()
    super.jinit_BasicGameResources_0()
    self.jfields_FlagGameResources()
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
    BasicGameResources.jget_stringBuffer().append_1(FlagGameResources.DESTROY)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(sizeString)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_DESTROY = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().delete_2(0, J.d_length_0(BasicGameResources.jget_stringBuffer()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(FlagGameResources.ICON)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(ROOT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_ICON_ANIMATION = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().delete_2(0, J.d_length_0(BasicGameResources.jget_stringBuffer()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(ROOT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(FlagGameResources.ICON)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(self.ICON_SIZE_pFlagGameResources)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_ICON = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().delete_2(0, J.d_length_0(BasicGameResources.jget_stringBuffer()))
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(ROOT)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(FlagGameResources.ICON_BUILD)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(string)
    if JThrowable.any_pending and JThrowable.pending != null: return
    BasicGameResources.jget_stringBuffer().append_1(self.ICON_SIZE_pFlagGameResources)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.RESOURCE_ICON_BUILD = J.d_toString_0(BasicGameResources.jget_stringBuffer())
    if JThrowable.any_pending and JThrowable.pending != null: return

