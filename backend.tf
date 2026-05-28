terraform {
    backend "s3" {
        bucket         = "tfstore-199228" # # Create the bucket first and then run terraform init
        region         = "us-east-1"
        key            = "./terraform.tfstate"
        use_lockfile   = true
        encrypt        = true
    }
}