/// Where a visit stands, which decides its one main action. [closed] is a visit that will not take place
/// (cancelled, missed or not seen).
enum VisitStep { notArrived, enterRoom, ready, inProgress, finished, closed }
