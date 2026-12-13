# Generated Code Do Not Modify
# package org.allbinary.animation.image
class_name LazyImageRotationAnimation
extends RotationAnimation

const jinterfaces_LazyImageRotationAnimation = " "
const jclassname_LazyImageRotationAnimation = "org.allbinary.animation.image.LazyImageRotationAnimation"
var logUtil_LazyImageRotationAnimation = null
var layoutIndex = 0
var instanceId = 0
var animationInterfaceFactoryInterface = null
var NULL_INDEX_ANIMATION = null
var animation = null
var scaleProperties = null
static var SET_REAL_ANIMATION = "setRealAnimation"
static func jget_SET_REAL_ANIMATION():
    return SET_REAL_ANIMATION
static func jset_SET_REAL_ANIMATION(value):
    SET_REAL_ANIMATION = value
    return value

func jfields_LazyImageRotationAnimation():
    self.logUtil_LazyImageRotationAnimation = LogUtil.getInstance_0()
    self.scaleProperties = ScaleProperties.jget_instance()
    return self

func jinit_LazyImageRotationAnimation_5(layoutIndex, instanceId, scaleProperties, animationInterfaceFactoryInterface, animationBehavior):
    super.jinit_RotationAnimation_3(AngleInfo.getInstance_1(AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance_1(4), animationBehavior)
    self.jfields_LazyImageRotationAnimation()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.layoutIndex = layoutIndex
    self.instanceId = instanceId
    self.animationInterfaceFactoryInterface = animationInterfaceFactoryInterface
    var imageCache = ImageCacheFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    imageCache.add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.scaleProperties = scaleProperties
    self.NULL_INDEX_ANIMATION = NullRotationAnimationFactory.getFactoryInstance_0().getInstance_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    pass
    self.animation = ActualRotationAnimation.jnew(self, animationBehavior).jinit_ActualRotationAnimation_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func setRealAnimation_0():
    while true:
        var animation = self.animation
        self.animationInterfaceFactoryInterface.setInitialScale_1(self.scaleProperties)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.animation = self.animationInterfaceFactoryInterface.getInstance_1(self.instanceId)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.animation.setState_1(animation)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_LazyImageRotationAnimation.put_4(self.commonStrings.EXCEPTION, self, LazyImageRotationAnimation.SET_REAL_ANIMATION, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func setScale_2(scaleX, scaleY):
    self.animation.setScale_2(scaleX, scaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getAnimationBehavior_0():
    return self.animation.getAnimationBehavior_0()

func set_1(gl):
    self.animation.set_1(gl)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setAlpha_1(alpha):
    self.animation.setAlpha_1(alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDx_1(dx):
    self.animation.setDx_1(dx)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setDy_1(dy):
    self.animation.setDy_1(dy)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setMaxScale_2(maxScaleX, maxScaleY):
    self.animation.setMaxScale_2(maxScaleX, maxScaleY)
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextRotation_0():
    var rotationAnimation = (self.animation)
    rotationAnimation.nextRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func previousRotation_0():
    var rotationAnimation = (self.animation)
    rotationAnimation.previousRotation_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextRotationX_0():
    var rotationAnimation = (self.animation)
    rotationAnimation.nextRotationX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func previousRotationX_0():
    var rotationAnimation = (self.animation)
    rotationAnimation.previousRotationX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func nextRotationZ_0():
    var rotationAnimation = (self.animation)
    rotationAnimation.nextRotationZ_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func previousRotationZ_0():
    var rotationAnimation = (self.animation)
    rotationAnimation.previousRotationZ_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func changeBasicColor_1(basicColor):
    self.animation.changeBasicColor_1(basicColor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getBasicColorP_0():
    return self.animation.getBasicColorP_0()

func getChangeBasicColor_0():
    return self.animation.getChangeBasicColor_0()

func getChangeColor_0():
    return self.animation.getChangeColor_0()

func getColor_0():
    return self.animation.getColor_0()

func getDx_0():
    return self.animation.getDx_0()

func getDy_0():
    return self.animation.getDy_0()

func isThreed_0():
    return self.animation.isThreed_0()

func nextFrame_0():
    self.animation.nextFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func reset_0():
    self.animation.reset_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func setFrame_1(index):
    self.animation.setFrame_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getFrame_0():
    return self.animation.getFrame_0()

func getAnimationSize_0():
    return self.animation.getAnimationSize_0()

func getSize_0():
    return self.animation.getSize_0()

func previousFrame_0():
    self.animation.previousFrame_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func isLastFrame_0():
    return self.animation.isLastFrame_0()

func setSequence_1(sequence):
    self.animation.setSequence_1(sequence)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getSequence_0():
    return self.animation.getSequence_0()

func getWidth_0():
    return self.animation.getWidth_0()

func paintXY_3(graphics, x, y):
    while true:
        self.animation.paintXY_3(graphics, x, y)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_LazyImageRotationAnimation.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func paintThreedXYZ_4(graphics, x, y, z):
    while true:
        self.animation.paintThreedXYZ_4(graphics, x, y, z)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        self.logUtil_LazyImageRotationAnimation.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func toString_0():
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var image = self.animationInterfaceFactoryInterface.getImage_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1(super.toString_0()).append_1(commonSeps.SPACE).append_1(image.getName_0()).append_1(commonSeps.SPACE).appendint_1(image.getWidth_0()).append_1(commonSeps.SPACE).appendint_1(image.getHeight_0()))

class ActualRotationAnimation extends RotationAnimation:
    var animationBehavior = null
    const jinterfaces_ActualRotationAnimation = " "
    const jclassname_ActualRotationAnimation = "org.allbinary.animation.image.ActualRotationAnimation"
    var jouter = null
    static func jnew(o, animationBehavior):
        var r = ActualRotationAnimation.new()
        r.jouter = o
        r.animationBehavior = animationBehavior
        return r
    var lazyImageRotationAnimation = null
    var index = 0
    
    func jfields_ActualRotationAnimation():
        return self
    
    func jinit_ActualRotationAnimation_1(lazyImageRotationAnimation):
        super.jinit_RotationAnimation_3(AngleInfo.getInstance_1(AngleFactory.getInstance_0().QUARTER_TOTAL_ANGLE), CircularIndexUtil.createInstance_1(4), animationBehavior)
        self.jfields_ActualRotationAnimation()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.lazyImageRotationAnimation = lazyImageRotationAnimation
        return self
    
    func setFrame_1(index):
        self.index = index
    
    func getFrame_0():
        return self.index
    
    func paintXY_3(graphics, x, y):
        while true:
            ImageCacheFactory.getInstance_0().insertFirst_1(self.jouter)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.lazyImageRotationAnimation.animation = self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    
    func paintThreedXYZ_4(graphics, x, y, z):
        while true:
            ImageCacheFactory.getInstance_0().insertFirst_1(self.jouter)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.lazyImageRotationAnimation.animation = self.lazyImageRotationAnimation.NULL_INDEX_ANIMATION
            break
        if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
            var e = JThrowable.take()
            var logUtil = LogUtil.getInstance_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
            logUtil.put_4(self.commonStrings.EXCEPTION, self, self.commonStrings.PROCESS, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return

