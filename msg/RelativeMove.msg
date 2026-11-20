# Offset relative to the current TCP pose (or to the end of the previous task step).
#   frame "tcp"  (default): translation and rotation in the TCP frame
#                           (e.g. translation.z = -0.10: 10 cm back along the tool Z axis).
#   frame "base":           translation in the planning frame; the rotation is about
#                           planning-frame axes through the TCP point.
string frame
geometry_msgs/Vector3 translation    # m
geometry_msgs/Vector3 rotation_rpy   # rad, roll/pitch/yaw (applied R = Rz(yaw) Ry(pitch) Rx(roll))
# true (default via clients): straight-line Cartesian path; false: pose goal with the planner list
bool linear
