function q_robot = RoboDK_Joints_UR18()

robot = RoboDK_getRobot_UR18();
q_robot = robot.Joints();
