# Terraform Lab 1 -- Simple ML Workspace on Google Cloud

## 📘 Overview

This lab demonstrates how to use **Terraform** to create a **simple
Machine Learning workspace** on Google Cloud.\
The workspace consists of: - A **Google Cloud Storage (GCS) bucket** for
storing datasets, models, and artifacts. - A **Compute Engine VM
instance** for running ML scripts, preprocessing data, and performing
basic training tasks.

This lab introduces core **Infrastructure-as-Code (IaC)** principles
using Terraform.

------------------------------------------------------------------------

## 🚀 What You Will Build

### 1. **GCS Bucket**

Used as storage for: - ML datasets\
- Model outputs\
- Logs\
- Experiment artifacts

### 2. **Compute Engine VM**

A lightweight VM (`e2-micro`) used for: - Running Python scripts\
- Conducting experiments\
- Basic ML workloads

------------------------------------------------------------------------

## 🧩 Files in This Lab

    Terraform_Lab1/
    │── provider.tf
    │── variables.tf
    │── main.tf
    │── outputs.tf
    │── terraform.tfvars
    │── README.md (this file)

------------------------------------------------------------------------

## 🛠 Step-by-Step Instructions

### **1️⃣ Authenticate with Google Cloud**

Run:

    gcloud init
    gcloud auth application-default login

### **2️⃣ Initialize Terraform**

    terraform init

### **3️⃣ Preview the resources**

    terraform plan

### **4️⃣ Create the ML workspace**

    terraform apply

Type **yes** when prompted.

### **5️⃣ Check your outputs**

Terraform displays: - Bucket name - VM external IP

### **6️⃣ Destroy resources (to avoid charges)**

    terraform destroy

------------------------------------------------------------------------

## 📦 Resources Created

### **Storage Bucket**

-   Name: defined in `terraform.tfvars`
-   Location: region specified in variables

### **Compute Engine VM**

-   Name: `mlops-lab-vm`
-   Machine type: `e2-micro`
-   OS: Debian 11
-   External IP: displayed in Terraform output

------------------------------------------------------------------------

## 📤 Outputs

Terraform prints: - **bucket_name** → The name of your created bucket\
- **vm_external_ip** → The public IP of your VM

------------------------------------------------------------------------

## 🎉 Summary

You built a reproducible, minimal ML workspace using Terraform.\
This foundation prepares you for more advanced MLOps concepts such as
CI/CD, pipelines, model deployment, and environment automation.

------------------------------------------------------------------------

