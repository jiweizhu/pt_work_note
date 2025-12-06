#!/bin/bash

if [[ $# -lt 2 ]]; then
    echo "Usage: $0 <NSI POD Key Name> <Cap Duration> <Store Path>"
    exit 1
fi

input_key_word=$1
flame_duration=$2
store_path=$3
echo "input values are: input_key_word=$input_key_word flame_duration=$flame_duration store_path=$store_path"
pod_path_to_store_arthas=/var/exposure
pod_arthas_path=/var/exposure/arthas
pod_arthas_output=/var/lib/jetty/arthas-output
arthas_batch_cmd_file_name=batch.as
arthas_batch_cmd_file=/root/tools/arthas/$arthas_batch_cmd_file_name

pod_instance=`kubectl -n gic get pods |grep -i $1 | grep -v idm `
pod_num=`echo "$pod_instance" | wc | awk {'print $1'}`
if [[ 1 -ne "$pod_num" ]];then
   echo "target pod instance is $1! Please make sure there is only one pod instance! "
   echo "This tool only support NSI services! "
   exit -1
fi

pod_name=`echo $pod_instance | awk {'print $1'}|head -n1`
echo "get pod_name ======= "$pod_name

jetty_pid=`kubectl  exec -it -n gic  -c main-app  $pod_name -- bash -c "jps -l"  | grep -i jetty |  awk {'print $1'}`
if [[ -z "$jetty_pid" ]];then
  # check if eiil-ldap service
  echo "check if eiil-ldap service... "
  jetty_pid=`kubectl  exec -it -n gic  -c main-app  $pod_name -- bash -c "jps -l"  | grep -i eiil |  awk {'print $1'}`
fi
echo "get jetty_pid ======= "$jetty_pid

echo "set arthas batch execution cmd: profiler start -d "$flame_duration
echo "profiler start -d  $flame_duration" > $arthas_batch_cmd_file

echo "copying arthas to pod: " $pod_name
kubectl cp /root/tools/arthas/  -n gic  -c main-app $pod_name:$pod_path_to_store_arthas

echo "rm before arthas flame files... "
kubectl  exec -it -n gic  -c main-app  $pod_name -- bash -c "rm -rf $pod_arthas_output"

echo "connect to target pod... "
kubectl  exec -it -n gic  -c main-app  $pod_name -- nohup bash -c " java -jar $pod_arthas_path/arthas-boot.jar $jetty_pid   > /dev/null 2>&1 & disown "
# wait arthas to attach JVM
sleep 8
echo "start to generate flame graph $flame_duration seconds... "
kubectl  exec -it -n gic  -c main-app  $pod_name -- bash -c " java -jar $pod_arthas_path/arthas-client.jar -f $pod_arthas_path/$arthas_batch_cmd_file_name 127.0.0.1 "
sleep $flame_duration
sleep 2
kubectl  exec -it -n gic  -c main-app  $pod_name -- bash -c "java -jar $pod_arthas_path/arthas-client.jar 127.0.0.1 3658 -c 'stop' "

if [[ -z "$store_path" ]];then
  echo "copying result from $pod_name:$pod_arthas_output to ========== "$input_key_word
  kubectl cp -n gic -c main-app $pod_name:$pod_arthas_output $input_key_word
else
  echo "copying result from $pod_name:$pod_arthas_output to ========== "$store_path
  kubectl cp -n gic -c main-app $pod_name:$pod_arthas_output $store_path
fi

echo "======= generate flame graph success ========== "