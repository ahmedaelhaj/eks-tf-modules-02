variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
}

variable "cluster_version" {
  description = "Kubernetes version"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs for node groups"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs (used for API endpoint if public access enabled)"
  type        = list(string)
}

variable "tags" {
  description = "Additional tags for all resources"
  type        = map(string)
  default     = {}
}

# Node group variables (mirroring eksctl config)
variable "node_group_name" {
  description = "Name of the managed node group"
  type        = string
  default     = "standard-nodes"
}

variable "instance_types" {
  description = "EC2 instance types for the node group"
  type        = list(string)
  default     = ["t3.small"]
}

variable "desired_size" {
  description = "Desired number of nodes"
  type        = number
  default     = 4
}

variable "max_size" {
  description = "Maximum number of nodes"
  type        = number
  default     = 6
}

variable "min_size" {
  description = "Minimum number of nodes"
  type        = number
  default     = 1
}

variable "volume_size" {
  description = "Root volume size in GB"
  type        = number
  default     = 20
}

variable "volume_type" {
  description = "Root volume type"
  type        = string
  default     = "gp3"
}

variable "volume_encrypted" {
  description = "Encrypt root volume"
  type        = bool
  default     = true
}

variable "node_labels" {
  description = "Kubernetes labels for nodes"
  type        = map(string)
  default = {
    role        = "worker"
    environment = "dev"
  }
}

variable "node_tags" {
  description = "AWS tags for node group resources"
  type        = map(string)
  default = {
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}

variable "ssh_allow" {
  description = "Allow SSH access to nodes"
  type        = bool
  default     = false
}

variable "max_unavailable" {
  description = "Maximum number of nodes unavailable during rolling update"
  type        = number
  default     = 1
}

# IAM addon policies for node role
variable "enable_autoscaler_policy" {
  description = "Attach cluster autoscaler policy to node role"
  type        = bool
  default     = true
}

variable "enable_cloudwatch_policy" {
  description = "Attach CloudWatch agent policy to node role"
  type        = bool
  default     = true
}

variable "enable_xray_policy" {
  description = "Attach X-Ray daemon policy to node role"
  type        = bool
  default     = true
}