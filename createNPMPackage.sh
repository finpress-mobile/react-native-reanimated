#!/bin/bash
set -e
set -x

ROOT=$(pwd)

unset CI

# Specify the RN version and engine to be used for generating the Android binaries
version="0.66.2"
version_name="66"
for_hermes="True"
engine="hermes"

echo "Generating Android binaries for RN version '$version' and engine '$engine'"

yarn add react-native@"${version}"

cd android 

echo "APPLY PATCH"
versionNumber=${version_name}
cd ./rnVersionPatch/$versionNumber
rm -rf ../backup/*
cp -r . ../backup
if [ "$(find . | grep 'java')" ];
then 
  fileList=$(find . | grep -i 'java')
  for file in $fileList; do
    echo "COPY: $file"
    cp ../../src/main/java/com/swmansion/reanimated/$file ../backup/$file
    cp $file ../../src/main/java/com/swmansion/reanimated/$file
  done
else
pwd
  echo "NO PATCH";
fi
cd ../..

./gradlew clean

# This task has to be explicitly run to ensure that third party NDK headers
# are prepared before building.
./gradlew externalNativeBuildCleanDebug

FOR_HERMES=${for_hermes} ./gradlew :assembleDebug

cd ./rnVersionPatch/$versionNumber
if [ $(find . | grep 'java') ];
then 
  echo "RESTORE BACKUP"
  for file in $fileList; do
    echo "BACKUP: $file"
    cp ../backup/$file ../../src/main/java/com/swmansion/reanimated/$file
  done
  echo "CLEAR BACKUP"
  rm -rf ../backup/*
fi
cd ../..

cd $ROOT

rm -rf android-npm/react-native-reanimated-"${version_name}-${engine}".aar
cp android/build/outputs/aar/*.aar android-npm/react-native-reanimated-"${version_name}-${engine}".aar

rm -rf libSo
mkdir libSo
cd libSo
mkdir fbjni
cd fbjni
wget https://repo1.maven.org/maven2/com/facebook/fbjni/fbjni/0.2.2/fbjni-0.2.2.aar
unzip fbjni-0.2.2.aar 
rm -r $(find . ! -name '.' ! -name 'jni' -maxdepth 1)
rm $(find . -name '*libc++_shared.so')
cd ../..

yarn add react-native@"${version}" --dev

mv android android-temp
mv android-npm android

yarn run type:generate

npm pack

mv android android-npm
mv android-temp android

rm -rf ./libSo
rm -rf ./lib
rm -rf ./android/rnVersionPatch/backup/*
touch ./android/rnVersionPatch/backup/.gitkeep

echo "Done!"
