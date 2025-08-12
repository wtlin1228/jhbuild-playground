```shell
$ docker build -t jhbuild-cmake .
$ docker run -it jhbuild-cmake

# in docker container
$ jhbuild build cmake-hello-world
$ /home/customuser/install/bin/hello
```
