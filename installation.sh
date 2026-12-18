curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl.sha256"


sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm -f kubectl kubectl.sha256

curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
rm -f minikube-linux-amd64
minikube start --driver=docker
minikube delete
minikube start --driver=docker --cpus=1 --memory=1800mb --force
kubectl run test-nginx --image=nginx:alpine 
kubectl get pods 

#jenkins instaalltion <<<<<start >>>>>

sudo apt update
sudo apt install -y fontconfig openjdk-21-jre-headless wget

sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null


sudo apt update
sudo apt install -y jenkins
sudo systemctl enable --now jenkins


sudo usermod -aG docker jenkins
sudo systemctl restart jenkins
#jenkins instaalltion <<<<< END  >>>>>



#view password
sudo cat /var/lib/jenkins/secrets/initialAdminPassword



#Copy the minikube profile and kubeconfig to the jenkins user and fix ownership

sudo mkdir -p /var/lib/jenkins/.minikube /var/lib/jenkins/.kube
sudo cp -r /root/.minikube/* /var/lib/jenkins/.minikube/
sudo cp /root/.kube/config /var/lib/jenkins/.kube/
sudo sed -i 's|/root/.minikube|/var/lib/jenkins/.minikube|g' /var/lib/jenkins/.kube/config
sudo chown -R jenkins:jenkins /var/lib/jenkins/.minikube /var/lib/jenkins/.kube
