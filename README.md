SERVER PERFORMANCE STATS
========================

A simple Bash script that prints basic server performance statistics (snapshot).


REQUIREMENTS COVERED
--------------------

- Total CPU usage
- Total memory usage (Free vs Used including percentage)
- Total disk usage (Free vs Used including percentage)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage


RUN (LINUX)
-----------

chmod +x server-stats.sh
./server-stats.sh


RUN (macOS VIA DOCKER)
----------------------

The script is intended to run on Linux (project requirement). On macOS you can test it inside a Linux container using Docker.

1) Start a Linux shell (Ubuntu) and mount the current project folder:

docker run --rm -it -v "$PWD":/work -w /work ubuntu:24.04 bash

2) Inside the container, install required tools and run the script:

apt update
apt install -y procps
chmod +x server-stats.sh
./server-stats.sh

To exit the container:

exit


NOTES
-----

- This script prints a single snapshot of the current system state.
- The “Top 5 processes” lists will show processes running on the Linux machine where the script is executed (or inside the container when using Docker).


PROJECT PAGE
------------

https://roadmap.sh/projects/server-stats
