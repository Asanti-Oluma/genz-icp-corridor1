# GenZ-ICP on Ground-Challenge Corridor1

Asanti Oluma, UGR/8165/16. Odometry assignment, combination 6 (GenZ-ICP and RKO-LIO).

Screen recording: https://drive.google.com/file/d/1OYRMklCNlbN_QqMbAO446qXCnNUHAb7O/view?usp=sharing

Ppt presentation recording: https://drive.google.com/file/d/1AJQGm4iLrob8u5ARKocQLSW6efBY03kN/view?usp=sharing

## Environment
Ubuntu 22.04.5, ROS 2 Humble, VirtualBox VM (2 CPUs, 3.8 GiB RAM), evo 1.38.0, rosbags 0.11.11.
GenZ-ICP: https://github.com/cocel-postech/genz-icp at commit ba0e648.

## Data
Download the Corridor1 rosbag and psudo_gt file from https://github.com/sjtuyinjie/Ground-Challenge

## Build
    mkdir -p ~/colcon_ws/src && cd ~/colcon_ws/src
    git clone https://github.com/cocel-postech/genz-icp.git
    git -C genz-icp checkout ba0e648
    cp /path/to/this/repo/config/*.yaml genz-icp/ros/config/
    cd ~/colcon_ws
    MAKEFLAGS="-j1" colcon build --packages-select genz_icp --cmake-args -DCMAKE_BUILD_TYPE=Release
    source install/setup.bash

## Convert the bag
    rosbags-convert --src corridor1.bag --dst ~/corridor1_ros2 --dst-version 8 --include-topic /velodyne_points /imu/data

## Run (three terminals, each with ROS and the workspace sourced)
    ros2 launch genz_icp odometry.launch.py topic:=/velodyne_points config_file:=corridor.yaml visualize:=false
    ros2 bag record -o ~/genz_run /genz/odometry
    ros2 bag play ~/corridor1_ros2 --rate 0.1 --topics /velodyne_points

For the parameter study use corridor_p0.yaml (threshold 0.0) or corridor_p34.yaml (0.34).

## Evaluate
    evo_traj bag2 ~/genz_run /genz/odometry --save_as_tum
    ./scripts/fix_gt.sh corridor1.txt trajectories/ground_truth_repaired.tum
    ./scripts/evaluate.sh genz_odometry.tum

## Results (metres)
| planarity_threshold | APE RMSE | RPE RMSE |
|---|---|---|
| 0.0 | 0.078 | 0.022 |
| 0.2 | 0.052 | 0.017 |
| 0.34 | 0.054 | 0.018 |
