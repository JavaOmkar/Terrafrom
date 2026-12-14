# 1. Create S3 Bucket
resource "aws_s3_bucket" "static_website" {
  bucket = var.bucket_name

  tags = {
    Name        = "Static Website"
    Environment = "Dev"
  }
}

# 2. Configure Public Access
resource "aws_s3_bucket_public_access_block" "static_website" {
  bucket = aws_s3_bucket.static_website.id

  block_public_acls       = true
  block_public_policy     = false
  ignore_public_acls      = true
  restrict_public_buckets = false
}


# 3. Enable Static Website Hosting
resource "aws_s3_bucket_website_configuration" "static_website" {
  bucket = aws_s3_bucket.static_website.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

# 4. Create Bucket Policy
resource "aws_s3_bucket_policy" "static_website" {
  bucket = aws_s3_bucket.static_website.id

  depends_on = [
    aws_s3_bucket_public_access_block.static_website
  ]

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Sid       = "PublicReadGetObject"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"

      Resource = "${aws_s3_bucket.static_website.arn}/*"
    }]
  })
}

# 5. Upload index.html
resource "aws_s3_object" "index" {
  bucket       = aws_s3_bucket.static_website.id
  key          = "index.html"
  source       = "${path.module}/website/index.html"
  content_type = "text/html"

  etag = filemd5("${path.module}/website/index.html")
}

# 6. Upload error.html
resource "aws_s3_object" "error" {
  bucket       = aws_s3_bucket.static_website.id
  key          = "error.html"
  source       = "${path.module}/website/error.html"
  content_type = "text/html"

  etag = filemd5("${path.module}/website/error.html")
}

# 7. Output Website URL
output "s3_website_endpoint" {
  description = "S3 Static Website URL"

  value = "http://${aws_s3_bucket_website_configuration.static_website.website_endpoint}"
}

# Create IAM Policies for EKS Cluster and Node Group

# 1. EKS Cluster Policy
resource "aws_iam_policy" "eks_cluster_policy" {
  name        = "My-EKS-Cluster-Policy"
  description = "Policy for EKS Cluster"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"
        Action = [
          "eks:DescribeCluster",
          "eks:ListClusters"
        ]
        Resource = "*"
      }
    ]
  })
}

# 2. EKS Node Group Policy
resource "aws_iam_policy" "eks_nodegroup_policy" {
  name        = "My-EKS-NodeGroup-Policy"
  description = "Policy for EKS Worker Nodes"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"
        Action = [
          "ec2:DescribeInstances",
          "ec2:DescribeNetworkInterfaces",
          "ec2:DescribeTags",
          "ecr:GetAuthorizationToken",
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage"
        ]
        Resource = "*"
      }
    ]
  })
}


