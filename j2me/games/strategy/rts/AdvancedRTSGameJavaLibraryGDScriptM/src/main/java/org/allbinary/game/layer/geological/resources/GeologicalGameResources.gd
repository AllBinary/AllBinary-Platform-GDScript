# Generated Code Do Not Modify
# package org.allbinary.game.layer.geological.resources
class_name GeologicalGameResources
extends BasicGameResources

const jinterfaces_GeologicalGameResources = " "
const jclassname_GeologicalGameResources = "org.allbinary.game.layer.geological.resources.GeologicalGameResources"
static var instance = null
static func jget_instance():
    jclinit_GeologicalGameResources()
    return instance
static func jset_instance(value):
    jclinit_GeologicalGameResources()
    instance = value
    return value

static var jclinitstate_GeologicalGameResources = false
static func jclinit_GeologicalGameResources():
    if jclinitstate_GeologicalGameResources:
        return
    jclinitstate_GeologicalGameResources = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_GeologicalGameResources():
    return self

static func getInstance_0():
    jclinit_GeologicalGameResources()
    if J.jsame(GeologicalGameResources.instance, NullUtil.getInstance_0().NULL_OBJECT):
        GeologicalGameResources.instance = GeologicalGameResources.new().jinit_GeologicalGameResources_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GeologicalGameResources.instance

func jinit_GeologicalGameResources_0():
    jclinit_GeologicalGameResources()
    super.jinit_BasicGameResources_0()
    self.jfields_GeologicalGameResources()
    var ROOT = "/resource"
    var SMALL = "_20_by_20.png"
    var MEDIUM = SMALL
    var SIZE_FOUR = SMALL
    var SIZE_FIVE = SMALL
    var SIZE_SIX = SMALL
    var SIZE = [SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]
    super.init_2(ROOT, SIZE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func append_2(ROOT, sizeString):
    super.append_2(ROOT, sizeString)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getString_0():
    if AndroidUtil.isAndroid_0():
        return GameGraphicsResourceUtil.getInstance_0().getStringForFeature_1(GraphicsFeatureFactory.getInstance_0().SPRITE_QUARTER_ROTATION_GRAPHICS)
    else:
        return super.getString_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

