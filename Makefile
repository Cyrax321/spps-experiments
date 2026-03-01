# SPPS Experiment Suite — Makefile
CXX      = g++
CXXFLAGS = -std=c++17 -O3 -march=native -I.
PBFLAGS  = $(shell pkg-config --cflags --libs protobuf)
LIBS     = -lflatbuffers -lzstd -lpthread
PB_SRC   = tree.pb.cc

.PHONY: all clean

all:
	@echo "Targets will be added as experiments are implemented"

clean:
	rm -f *.o
	@echo "Cleaned"
