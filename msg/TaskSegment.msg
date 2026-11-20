# One planned segment of a stored plan (arm/plan response), for preview.
string step_name
uint8 step_type                       # TaskStep type
int32 step_index
moveit_msgs/RobotTrajectory trajectory  # empty for non-motion steps
string planner
float64 duration_sec
