function RoboDK_moveRobot_UR18(q)

robot = RoboDK_getRobot_UR18();

robot.MoveJ(q);
