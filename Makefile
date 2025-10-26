
CC := gcc
CFLAGS := -Wall

SRC_DIR := ./src
INC_DIR := ./inc
OBJ_DIR := ./obj
LIB_DIR := ./lib

SRCS := $(wildcard ${SRC_DIR}/*.c)
OBJS := $(patsubst %.c,${OBJ_DIR}/%.o,$(notdir ${SRCS}))
LIBS := $(patsubst %.c,${LIB_DIR}/%.a,$(notdir ${SRCS}))

all: ${LIBS}

clean:
	rm -rf ${LIB_DIR} ${OBJ_DIR}

${OBJ_DIR}:
	mkdir -p ${OBJ_DIR}

${OBJ_DIR}/%.o: ${SRC_DIR}/%.c | ${OBJ_DIR}
	${CC} ${CFLAGS} -I${INC_DIR} -c $< -o $@

${LIB_DIR}:
	mkdir -p ${LIB_DIR}

${LIB_DIR}/%.a: ${OBJ_DIR}/%.o | ${LIB_DIR}
	ar rcs $@ $^
