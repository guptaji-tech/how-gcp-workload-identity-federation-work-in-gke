#Enable GKE API in GCP
gcloud services enable container.googleapis.com

#Create a GKE cluster with WLI enabled
gcloud container clusters create my-gke-cluster --zone asia-south1-a --num-nodes 1 --machine-type e2-medium --no-enable-autoscaling --workload-pool=$(gcloud config get-value project).svc.id.goog --disk-type pd-standard

#Enable cloud storage apis in GCP
gcloud services enable storage.googleapis.com

#Create a storage bucket in GCP
gcloud storage buckets create gs://guptaji-tech-bucket

#List storage buckets
gsutil ls

#Get cluster credentials in GCP
gcloud container clusters get-credentials my-gke-cluster --zone asia-south1-a --project guptaji-tech-public

#Create a Kubernetes service account in GKE cluster
kubectl create serviceaccount my-service-account

#Get running pods in GKE cluster in default namespace
kubectl get pods

#To exec inside a pod in default namespace
kubectl exec -it gcloud-pod -- bash

#Create a Google service account in GCP
gcloud iam service-accounts create my-gsa --display-name="My GSA"

#Grant bucket viewer role to GCP service account
gcloud projects add-iam-policy-binding guptaji-tech-public --member="serviceAccount:my-gsa@guptaji-tech-public.iam.gserviceaccount.com" --role="roles/storage.bucketViewer"

#Grant workload identity user role to KSA on GSA
gcloud iam service-accounts add-iam-policy-binding my-gsa@guptaji-tech-public.iam.gserviceaccount.com --role roles/iam.workloadIdentityUser --member "serviceAccount:guptaji-tech-public.svc.id.goog[default/my-service-account]"

#Annotate KSA with GSA
kubectl annotate serviceaccount my-service-account iam.gke.io/gcp-service-account=my-gsa@guptaji-tech-public.iam.gserviceaccount.com
