# Cloud, Kubernetes and infrastructure tools.
# terraform, kubectl and helm are in ../../mise/config.toml because their versions change per project.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Cloud
    aws-vault
    awscli2
    databricks-cli
    google-cloud-sdk
    ssm-session-manager-plugin

    # Kubernetes and containers
    argocd
    crane
    k9s
    kind
    kubebuilder
    kubectx
    kustomize
    stern
    velero

    # Infrastructure as code and scanning
    actionlint
    terraform-docs
    trivy

    # Networking
    ngrok
  ];
}
