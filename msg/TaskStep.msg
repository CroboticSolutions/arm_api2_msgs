# One step of an arm task (arm/plan, arm/execute_task). Every motion step is planned
# from the end state of the previous step, so the whole task is planned before
# anything moves.
uint8 MOVE_JOINT=0           # joint_state
uint8 MOVE_POSE=1            # pose (+ planner)
uint8 MOVE_CARTESIAN_PATH=2  # waypoints (straight segments, full path required)
uint8 MOVE_RELATIVE=3        # relative
uint8 MOVE_NAMED=4           # named_pose
uint8 GRIPPER_OPEN=5
uint8 GRIPPER_CLOSE=6
uint8 GRIPPER_POSITION=7     # gripper_position (0 = open .. 1 = closed, Robotiq-normalized)
uint8 ATTACH=8               # object_id (+ attach_link, touch_links)
uint8 DETACH=9               # object_id
uint8 WAIT=10                # duration_sec
uint8 SET_SPEED=11           # vel_scaling / acc_scaling for the following motion steps

uint8 type
string name                  # optional label (feedback, errors)

sensor_msgs/JointState joint_state
geometry_msgs/PoseStamped pose
# MOVE_POSE planner: "" = configured planner list (planning.pose_planners),
# "pilz_PTP", "pilz_LIN", "ompl_<planner id>" (e.g. "ompl_RRTConnect")
string planner
geometry_msgs/PoseStamped[] waypoints
RelativeMove relative
string named_pose

float64 gripper_position
float64 gripper_max_effort   # 0 = default

string object_id
string attach_link           # "" = end-effector link
string[] touch_links         # "" = robot.attach_touch_links from the YAML, else attach_link only

float64 duration_sec

float64 vel_scaling          # 0 = keep
float64 acc_scaling          # 0 = keep
