provider "aws" {
  region = var.aws_region
}

# ── ECR (shared registry) ────────────────────────────────────
module "ecr" {
  source    = "./modules/ecr"
  repo_name = "cloud-platform-starter"
}

# ── EKS ─────────────────────────────────────────────────────
module "eks" {
  source     = "./modules/eks"
  aws_region = var.aws_region
  subnet_ids = var.public_subnet_ids
  vpc_id     = var.vpc_id
}