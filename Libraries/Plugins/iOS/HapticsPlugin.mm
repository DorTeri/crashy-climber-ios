#import <UIKit/UIKit.h>

// Called from HapticManager.cs via P/Invoke.
// style: 0 = Light, 1 = Medium, 2 = Heavy  (UIImpactFeedbackStyle values)
extern "C" {
    void _TriggerImpactHaptic(int style) {
        if (@available(iOS 10.0, *)) {
            UIImpactFeedbackStyle feedbackStyle = (UIImpactFeedbackStyle)style;
            UIImpactFeedbackGenerator *generator =
                [[UIImpactFeedbackGenerator alloc] initWithStyle:feedbackStyle];
            [generator prepare];
            [generator impactOccurred];
        }
    }
}
