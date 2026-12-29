#!/usr/bin/env python

BUCKET = 's3-bucket-dvlp-workshop-5a30'

import boto3

s3 = boto3.resource('s3')
bucket = s3.Bucket(BUCKET)
bucket.object_versions.delete()
