############################
# IAM Role for SageMaker
############################

resource "aws_iam_role" "sagemaker_execution_role" {
  name = "${var.name}-execution-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "sagemaker.amazonaws.com"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "sagemaker_full_access" {
  role       = aws_iam_role.sagemaker_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSageMakerFullAccess"
}

resource "aws_iam_role_policy_attachment" "s3_readonly" {
  role       = aws_iam_role.sagemaker_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

############################
# SageMaker Notebook Instance
############################

resource "aws_sagemaker_notebook_instance" "this" {
  name                   = var.name
  role_arn               = aws_iam_role.sagemaker_execution_role.arn
  instance_type          = var.instance_type
  volume_size            = var.volume_size
  direct_internet_access = var.direct_internet_access
  subnet_id              = var.subnet_id
  security_groups        = var.security_group_ids
  root_access            = var.root_access
}

############################
# Outputs
############################

output "notebook_name" {
  value = aws_sagemaker_notebook_instance.this.name
}

output "notebook_arn" {
  value = aws_sagemaker_notebook_instance.this.arn
}

output "execution_role_arn" {
  value = aws_iam_role.sagemaker_execution_role.arn
}