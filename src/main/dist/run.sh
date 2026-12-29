#!/usr/bin/env bash
# runs the pipeline

. /etc/profile
APPDIR=/home/rgddata/pipelines/protein-qc-pipeline
SERVER=`hostname -s | tr '[a-z]' '[A-Z]'`
EMAIL_LIST="mtutaj@mcw.edu jthota@mcw.edu"

cd $APPDIR
java -Dlog4j.configurationFile=file://$APPDIR/properties/log4j2.xml \
  -Dspring.config=../properties/default_db2.xml \
  -jar lib/protein-qc-pipeline.jar "$@" | tee run.log
if [ ${PIPESTATUS[0]} -eq 0 ]; then STATUS="OK"; else STATUS="FAILED"; fi

mailx -s "[$SERVER] Protein Qc Pipeline $STATUS" $EMAIL_LIST < run.log

echo "==="