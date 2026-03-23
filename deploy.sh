aws deploy create-deployment-group \
  --application-name my-devops-app \
  --deployment-group-name my-devops-group \
  --service-role-arn arn:aws:iam::198831391245:role/CodeDeployServiceRole \
  --ec2-tag-filters Key=Name,Value=codedeploy-instance,Type=KEY_AND_VALUE \
  --deployment-config-name CodeDeployDefault.AllAtOnce

aws deploy create-application \
  --application-name my-devops-app \
  --compute-platform Server

aws deploy create-deployment \
  --application-name my-devops-app \
  --deployment-group-name my-devops-group \
  --s3-location bucket=my-devops-codedeploy-bucket,key=app.zip,bundleType=zip
