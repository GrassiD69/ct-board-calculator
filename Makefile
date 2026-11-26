SHELL       := /usr/bin/env bash

# -----------------------------------------------------------------------------
# Path to the "common" folder of the CT1 course repository (ct1-students).
# It provides root.mk (build rules, flash/debug targets), libctboard
# (startup code, linker script, HAL) and the OpenOCD/GDB configs.
#
# Set it in a local, uncommitted .env file (see .env.example):
#   COMMON_DIR=/path/to/ct1-students/common
# or on the command line:
#   make COMMON_DIR=/path/to/ct1-students/common
# -----------------------------------------------------------------------------
-include .env

ifeq ($(strip $(COMMON_DIR)),)
    $(error COMMON_DIR is not set. Copy .env.example to .env and set the path to ct1-students/common)
endif

LIB_DIR     := $(COMMON_DIR)/libctboard

SRC_DIR     := ./src
INC_DIR     := ./inc
OBJ_DIR     := ./obj
BIN_DIR     := ./bin

AS_SRC      := calc.s \
               io.s

C_DEF       := PLATFORM_M0
C_INC       :=
C_SRC       := main.c

ifeq ($(wildcard $(COMMON_DIR)/root.mk),)
    $(error CT1 course files not found at '$(COMMON_DIR)'. Run: make COMMON_DIR=/path/to/ct1-students/common)
endif

include     $(COMMON_DIR)/root.mk
