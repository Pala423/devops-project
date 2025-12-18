#!/bin/bash

LOG_FILE="/opt/devops-project/scripts/setup.log"

echo "===== DevOps setup started =====" | tee -a "$LOG_FILE"

echo "Updating system..." | tee -a "$LOG_FILE"
sudo apt update && sudo apt upgrade -y | tee -a "$LOG_FILE"

echo "Installing Java 17, Gradle, Git..." | tee -a "$LOG_FILE"
sudo apt install -y openjdk-17-jdk gradle git | tee -a "$LOG_FILE"

echo "Verifying versions..." | tee -a "$LOG_FILE"
java -version 2>&1 | tee -a "$LOG_FILE"
gradle -v | tee -a "$LOG_FILE"
git --version | tee -a "$LOG_FILE"

echo "===== DevOps setup completed =====" | tee -a "$LOG_FILE"
