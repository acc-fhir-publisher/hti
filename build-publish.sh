#!/bin/bash
# CI build (runs inside accnewzealand/ig-publisher container, same as the ICP IG)
set -e
cp -r /root/.fhir /github/home/.fhir || true
cp /publisher.jar /apps/hti/publisher.jar
cd /apps/hti
export JAVA_OPTS="-Xmx4g"
sushi -s -o .
cp -r /github/home/.fhir /root/.fhir || true
java $JAVA_OPTS -jar publisher.jar -ig .
mkdir -p package
cp output/package.r4.tgz package
cd package
tar -xzf package.r4.tgz
mv package/* .
rm -rf package package.r4.tgz
