cmake_minimum_required(VERSION 3.8)
project(arm_api2_msgs)


# Silence CMP0167 dev warnings from MoveIt config extras that still call
# find_package(Boost): use Boost's own CMake config instead of the removed
# FindBoost module.
if(POLICY CMP0167)
  cmake_policy(SET CMP0167 NEW)
endif()

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# find dependencies
find_package(ament_cmake REQUIRED)
# uncomment the following section in order to fill in
# further dependencies manually.
find_package(std_msgs REQUIRED)
find_package(sensor_msgs REQUIRED)
find_package(geometry_msgs REQUIRED)
find_package(moveit_msgs REQUIRED)
#find_package(geometry_msgs REQUIRED)
find_package(rosidl_default_generators REQUIRED)

rosidl_generate_interfaces(${PROJECT_NAME}
  "srv/ChangeState.srv"
  "srv/SetStringParam.srv"
  "srv/SetVelAcc.srv"
  "srv/AddCollisionObject.srv"
  "srv/AddGraspedObject.srv"
  "srv/ZoneMutex.srv"
  "srv/SetZoneBounds.srv"
  "srv/GetZoneStatus.srv"
  "srv/ForceReleaseZone.srv"
  "srv/SetPathConstraints.srv"
  "srv/ClearPathConstraints.srv"
  "msg/CartesianWaypoints.msg"
  "msg/PlanStatus.msg"
  "msg/RelativeMove.msg"
  "msg/TaskStep.msg"
  "msg/TaskSegment.msg"
  "srv/PlanTask.srv"
  "srv/SaveNamedPose.srv"
  "srv/ListNamedPoses.srv"
  "srv/NameRequest.srv"
  "srv/AttachObject.srv"
  "srv/DetachObject.srv"
  "srv/AddCollisionMesh.srv"
  "srv/ListCollisionObjects.srv"
  "srv/CheckReachability.srv"
  "srv/CheckCartesianPath.srv"
  "action/GripperControl.action"
  "action/MoveCartesian.action"
  "action/MoveCartesianPath.action"
  "action/MoveJoint.action"
  "action/ExecutePlan.action"
  "action/ExecuteTask.action"
  "action/MoveRelative.action"
  "action/MoveToNamed.action"
  DEPENDENCIES std_msgs geometry_msgs sensor_msgs moveit_msgs
)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  # the following line skips the linter which checks for copyrights
  # uncomment the line when a copyright and license is not present in all source files
  #set(ament_cmake_copyright_FOUND TRUE)
  # the following line skips cpplint (only works in a git repo)
  # uncomment the line when this package is not in a git repo
  #set(ament_cmake_cpplint_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()
endif()

ament_export_dependencies(rosidl_default_runtime std_msgs geometry_msgs moveit_msgs)
ament_package()
