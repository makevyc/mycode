#!/bin/bash
WORKING_DIR=`pwd`
PROTOC=$WORKING_DIR/tools/protoc
PROTO_PATH=$WORKING_DIR/proto
PROTO_PATH2=$WORKING_DIR/proto2
CPP_OUT_PATH=$WORKING_DIR/src/pb

if [ ! -d $CPP_OUT_PATH ]; then
	mkdir -p &CPP_OUT_PATH
fi

chmod +x $PROTOC
proto_lists=`ls $PROTO_PATH`
for file in $proto_lists
do
	echo $file
	$PROTOC --proto_path=$PROTO_PATH --cpp_out=$CPP_OUT_PATH $file
done

proto_lists=`ls $PROTO_PATH2`
for file in $proto_lists
do
	echo $file
	$PROTOC --proto_path=$PROTO_PATH2 --proto_path=$PROTO_PATH --cpp_out=$CPP_OUT_PATH $file
done

SRC_DIR=$WORKING_DIR/src
BUILD_RELEASE_DIR=$WORKING_DIR/build_release
if [ ! -d $BUILD_RELEASE_DIR ]; then
	mkdir -p $BUILD_RELEASE_DIR
fi
cd $BUILD_RELEASE_DIR
cmake $SRC_DIR
make
