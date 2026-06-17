variable "name" {
  description = "SageMaker Notebook Name"
  type        = string
}

variable "instance_type" {
  description = "Notebook Instance Type"
  type        = string
}

variable "volume_size" {
  description = "EBS Volume Size in GB"
  type        = number
}

variable "direct_internet_access" {
  description = "Enable internet access"
  type        = string
  default     = "Disabled"
}

variable "region" {
  description = "The region where the bucket is created"
  type        = string
}

variable "root_access" {
  description = "Specifies whether root access is enabled for users of the SageMaker notebook instance. Supported values include Enabled and Disabled."
  type        = string
  default     = "Enabled"
}

variable "subnet_id" {
  description = "Subnet ID where the SageMaker Notebook Instance will be deployed. Required when direct_internet_access is set to Disabled."
  type        = string
}

variable "security_group_ids" {
  description = "List of Security Group IDs to associate with the SageMaker Notebook Instance. Required when direct_internet_access is set to Disabled."
  type        = list(string)
}

variable "role_arn" {
  description = " The ARN of the IAM role"
  type        = string
}