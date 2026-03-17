# Minikube

minikube start --cpus=4 --memory=6192 --driver=docker
minikube addons enable metrics-server
minikube kubectl -- create namespace free5gc

## look pods and service

minikube kubectl -- get pods -n free5gc

minikube kubectl -- get svc -n free5gc

## Logs of nrf and amf

minikube kubectl -- logs -n free5gc free5gc-helm-free5gc-nrf-nrf-794bd7d8f7-9f5kz

minikube kubectl -- logs -n free5gc free5gc-helm-free5gc-amf-amf-6954cb6bdb-wrpm5

## port-forward NRF

minikube kubectl -- port-forward -n free5gc svc/nrf-nnrf 8000:8000

## get status of pods and nodes

minikube kubectl -- top pods -n free5gc

minikube kubectl -- top nodes



##  wrk

sudo apt update
sudo apt install build-essential libssl-dev git -y

sudo apt update
sudo apt install unzip -y

wrk -t2 -c10 -d60s http://127.0.0.1:8000/

wrk -t2 -c50 -d60s http://127.0.0.1:8000/

wrk -t4 -c100 -d60s http://127.0.0.1:8000/



# Microk8s

microk8s kubectl create namespace free5gc

## look pods and service

microk8s kubectl get pods -n free5gc

microk8s kubectl get svc -n free5gc

## Logs of nrf and amf

microk8s kubectl logs -n free5gc free5gc-free5gc-nrf-nrf-65d55bb979-n5kqt

microk8s kubectl logs -n free5gc free5gc-free5gc-amf-amf-5b4d6944b6-c52tj

## port-forward NRF

microk8s kubectl port-forward -n free5gc svc/nrf-nnrf 8000:8000

## get status of pods and nodes

microk8s kubectl top pods -n free5gc

microk8s kubectl top nodes

# Helm

helm install free5gc ./chart -n free5gc -f values.yaml